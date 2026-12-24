import 'dart:math' show min;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/models/explorer_stop.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/sound_service.dart';
import '../../core/widgets/common.dart';
import '../mini_games/game_launcher.dart';

typedef GameLauncher = Future<GameResult?> Function(
    ExplorerStop stop, GameType type);

String gameImage(GameType type) {
  final name = switch (type) {
    GameType.skyMath => 'math',
    GameType.weather => 'weather',
    GameType.cloudPainting => 'cloude',
    GameType.memory => 'memory',
    GameType.quiz => 'quiz',
    GameType.flagMatch => 'flag',
    GameType.wordBuilder => 'word',
  };
  return 'assets/images/game_icons/$name.jpeg';
}

/// Bir durağın tanıtımı ve oyunları. Çocuk yeni açılan durağa gitmek isterse
/// o durakla birlikte kapanır.
class StopDetailScreen extends StatelessWidget {
  final ExplorerStop stop;
  final GameLauncher launcher;

  const StopDetailScreen({
    super.key,
    required this.stop,
    this.launcher = launchGame,
  });

  Future<void> _play(BuildContext context, GameType type) async {
    SoundService.to
      ..play(Sfx.tap)
      ..stopSpeaking();
    final result = await launcher(stop, type);
    if (result == null) return;
    final update = await ProgressService.to.recordAndCompare(stop.id, result);
    if (!context.mounted || !update.hasNews) return;
    await _celebrate(context, update);
  }

  Future<void> _celebrate(BuildContext context, ProgressUpdate update) async {
    final next = update.unlockedStops.firstOrNull;
    SoundService.to.play(update.newStamp ? Sfx.stamp : Sfx.complete);
    final goNext = await showDialog<bool>(
      context: context,
      builder: (context) =>
          _RewardDialog(stop: stop, update: update, next: next),
    );
    if (goNext == true && context.mounted) Navigator.of(context).pop(next);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final imageSize =
        min(size.width - 32, size.height * 0.42).clamp(150, 420).toDouble();
    return PopScope(
      onPopInvokedWithResult: (_, __) => SoundService.to.stopSpeaking(),
      child: Scaffold(
        appBar: AppBar(title: Text('${stop.city} ${stop.flagEmoji}')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: AppImage(
                      stop.imagePath,
                      width: imageSize,
                      height: imageSize,
                      label: '${stop.city}, ${stop.country} resmi',
                    ),
                  ),
                ),
              ),
              SafeArea(
                top: false,
                child: CenteredBody(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                    child: _content(context),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  stop.tagline,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
              ),
              SpeakButton(text: '${stop.city}. ${stop.tagline}'),
            ],
          ),
          const SectionTitle('Oyunlar'),
          for (final game in stop.games) ...[
            _GameCard(
              stop: stop,
              game: game,
              onTap: () => _play(context, game),
            ),
            const SizedBox(height: 10),
          ],
          Obx(() => Text(
                ProgressService.to.isStopCompleted(stop)
                    ? '🏅 Bu durağın damgası pasaportunda! Daha çok yıldız '
                        'için oyunları yeniden oynayabilirsin.'
                    : '🏅 Bütün oyunları bitir, ${stop.city} damgasını kazan!',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.deepGreen,
                ),
              )),
          if (stop.landmarks.isNotEmpty) ...[
            const SectionTitle('Görülecek yerler'),
            _CardGrid(cards: stop.landmarks),
          ],
          if (stop.culture.isNotEmpty) ...[
            const SectionTitle('Kültür köşesi'),
            _CardGrid(cards: stop.culture),
          ],
          if (stop.funFacts.isNotEmpty) ...[
            const SectionTitle('Biliyor muydun?'),
            for (final fact in stop.funFacts)
              _InfoTile(leading: '💡', title: fact, spoken: fact),
          ],
          if (stop.phrases.isNotEmpty) ...[
            const SectionTitle('Birkaç söz öğren'),
            for (final phrase in stop.phrases)
              _InfoTile(
                leading: '💬',
                title: phrase.text,
                subtitle: phrase.meaning,
                spoken: phrase.text,
                languageCode: phrase.languageCode,
              ),
          ],
        ],
      );
}

class _GameCard extends StatelessWidget {
  final ExplorerStop stop;
  final GameType game;
  final VoidCallback onTap;

  const _GameCard({
    required this.stop,
    required this.game,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('game-${game.name}'),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AppImage(
                    gameImage(game),
                    width: 68,
                    height: 68,
                    fallbackIcon: Icons.videogame_asset_rounded,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        gameTitle(game),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Obx(() => StarRow(
                          stars: ProgressService.to.starsFor(stop.id, game))),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const CircleAvatar(
                  backgroundColor: AppColors.deepOrange,
                  child: Icon(Icons.play_arrow_rounded, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      );
}

class _CardGrid extends StatelessWidget {
  final List<CultureCard> cards;

  const _CardGrid({required this.cards});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth > 560 ? 2 : 1;
          return Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final card in cards)
                SizedBox(
                  width: (constraints.maxWidth - (columns - 1) * 10) / columns,
                  child: _InfoTile(
                    leading: card.emoji,
                    leadingSize: 36,
                    title: card.title,
                    subtitle: card.description,
                    spoken: '${card.title}. ${card.description}',
                  ),
                ),
            ],
          );
        },
      );
}

class _InfoTile extends StatelessWidget {
  final String leading;
  final double leadingSize;
  final String title;
  final String? subtitle;
  final String spoken;
  final String languageCode;

  const _InfoTile({
    required this.leading,
    required this.title,
    required this.spoken,
    this.leadingSize = 26,
    this.subtitle,
    this.languageCode = 'tr-TR',
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Text(
                    leading,
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(fontSize: leadingSize),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: subtitle == null ? 16 : 18,
                          height: 1.35,
                          fontWeight: subtitle == null
                              ? FontWeight.w500
                              : FontWeight.w700,
                          color: subtitle == null
                              ? AppColors.textColor
                              : AppColors.navy,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.35,
                            color: AppColors.textColor,
                          ),
                        ),
                    ],
                  ),
                ),
                SpeakButton(text: spoken, languageCode: languageCode),
              ],
            ),
          ),
        ),
      );
}

class _RewardDialog extends StatelessWidget {
  final ExplorerStop stop;
  final ProgressUpdate update;
  final ExplorerStop? next;

  const _RewardDialog({required this.stop, required this.update, this.next});

  @override
  Widget build(BuildContext context) {
    final lines = [
      if (update.newStamp) '${stop.city} damgası pasaportuna basıldı!',
      if (update.worldOpened) 'Dünya haritası açıldı! 🌍',
      if (next != null) 'Yeni durak açıldı: ${next!.city}',
    ];
    return AlertDialog(
      scrollable: true,
      title: Column(
        children: [
          ExcludeSemantics(
            child: Text(
              update.newStamp ? '🏅' : '🗺️',
              textScaler: TextScaler.noScaling,
              style: const TextStyle(fontSize: 56),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            update.newStamp ? 'Damga kazandın!' : 'Harika!',
            textAlign: TextAlign.center,
          ),
        ],
      ),
      content: Text(
        lines.join('\n\n'),
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 17, height: 1.3),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsOverflowAlignment: OverflowBarAlignment.center,
      actionsOverflowButtonSpacing: 8,
      actions: [
        if (next != null)
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pop(true),
            icon: const Icon(Icons.flight_takeoff_rounded),
            label: Text('${next!.city} durağına uç'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Burada kal'),
        ),
      ],
    );
  }
}
