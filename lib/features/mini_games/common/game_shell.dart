import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/models/explorer_stop.dart';
import '../../../core/services/sound_service.dart';
import '../game_launcher.dart';
import 'game_ui.dart';

/// Oyun gövdesinin çerçeveyle konuştuğu arayüz.
class GameSession {
  final void Function(int done) reportProgress;
  final void Function({required int stars, required int score}) finish;

  const GameSession({required this.reportProgress, required this.finish});
}

enum _Phase { intro, playing, result }

/// Tüm mini oyunların ortak çerçevesi: anlatım, ilerleme çubuğu, çıkış onayı
/// ve yıldızlı sonuç. Oyun bitince [GameResult] ile, yarıda null ile kapanır.
class GameShell extends StatefulWidget {
  final ExplorerStop stop;
  final GameType type;
  final String emoji;
  final Color accent;
  final List<String> instructions;

  /// İlerleme çubuğundaki toplam adım sayısı.
  final int steps;
  final Widget Function(BuildContext context, GameSession session) builder;

  const GameShell({
    super.key,
    required this.stop,
    required this.type,
    required this.emoji,
    required this.accent,
    required this.instructions,
    required this.steps,
    required this.builder,
  });

  @override
  State<GameShell> createState() => _GameShellState();
}

class _GameShellState extends State<GameShell> {
  _Phase _phase = _Phase.intro;
  int _round = 0;
  int _done = 0;
  GameResult? _last;
  GameResult? _best;

  @override
  void dispose() {
    stopSpeaking();
    super.dispose();
  }

  void _start() {
    playSfx(Sfx.tap);
    stopSpeaking();
    setState(() {
      _phase = _Phase.playing;
      _round++;
      _done = 0;
    });
  }

  void _finish({required int stars, required int score}) {
    if (_phase != _Phase.playing) return;
    final result = GameResult(type: widget.type, stars: stars, score: score);
    final best = _best;
    playSfx(Sfx.complete);
    stopSpeaking();
    setState(() {
      _phase = _Phase.result;
      _last = result;
      if (best == null ||
          stars > best.stars ||
          (stars == best.stars && score > best.score)) {
        _best = result;
      }
    });
  }

  Future<void> _leave() async {
    if (_phase == _Phase.playing) {
      final leave = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Oyundan çıkalım mı?'),
          content: const Text('Çıkarsan bu oyunu sonra baştan oynarsın.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Çık'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: deep(widget.accent),
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Oynamaya devam'),
            ),
          ],
        ),
      );
      if (leave != true || !mounted) return;
    }
    Navigator.of(context).pop(_best);
  }

  void _showHelp() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nasıl oynanır?'),
        content: SingleChildScrollView(
          child: _Instructions(
            lines: widget.instructions,
            color: widget.accent,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Anladım'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    return PopScope<GameResult>(
      canPop: _phase == _Phase.intro,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: Scaffold(
        backgroundColor: soft(accent),
        appBar: AppBar(
          backgroundColor: deep(accent),
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: IconButton(
            tooltip: 'Oyundan çık',
            icon: const Icon(Icons.close_rounded),
            onPressed: _leave,
          ),
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              gameTitle(widget.type),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),
          actions: [
            if (_phase == _Phase.playing)
              IconButton(
                tooltip: 'Nasıl oynanır?',
                icon: const Icon(Icons.help_outline_rounded),
                onPressed: _showHelp,
              )
            else
              const SizedBox(width: 48),
          ],
        ),
        body: SafeArea(
          child: switch (_phase) {
            _Phase.intro => _IntroSheet(
                stop: widget.stop,
                emoji: widget.emoji,
                accent: accent,
                instructions: widget.instructions,
                onStart: _start,
              ),
            _Phase.playing => Column(
                children: [
                  _ProgressHeader(
                    emoji: widget.emoji,
                    accent: accent,
                    done: _done,
                    total: widget.steps,
                  ),
                  Expanded(
                    child: KeyedSubtree(
                      key: ValueKey(_round),
                      child: widget.builder(
                        context,
                        GameSession(
                          reportProgress: (done) =>
                              setState(() => _done = done),
                          finish: _finish,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            _Phase.result => _ResultView(
                stop: widget.stop,
                result: _last!,
                round: _round,
                accent: accent,
                onContinue: _leave,
                onReplay: _start,
              ),
          },
        ),
      ),
    );
  }
}

/// İçeriği dikeyde ortalar, sığmazsa kaydırır.
class _CenteredScroll extends StatelessWidget {
  final Widget child;

  const _CenteredScroll({required this.child});

  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: child,
          ),
        ),
      );
}

class _IntroSheet extends StatelessWidget {
  final ExplorerStop stop;
  final String emoji;
  final Color accent;
  final List<String> instructions;
  final VoidCallback onStart;

  const _IntroSheet({
    required this.stop,
    required this.emoji,
    required this.accent,
    required this.instructions,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    return _CenteredScroll(
      child: SoftCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Text(emoji, style: const TextStyle(fontSize: 64)),
            ),
            const SizedBox(height: 4),
            Text(
              '${stop.flagEmoji} ${stop.city}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: deep(accent),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Nasıl oynanır?',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: 'Sesli oku',
                  iconSize: 26,
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  onPressed: () => speakText(instructions.join(' ')),
                  icon: const Icon(Icons.volume_up_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _Instructions(lines: instructions, color: accent),
            const SizedBox(height: 20),
            BigButton(
              label: 'Başla!',
              icon: Icons.play_arrow_rounded,
              color: accent,
              onPressed: onStart,
            ),
          ],
        ),
      ),
    );
  }
}

class _Instructions extends StatelessWidget {
  final List<String> lines;
  final Color color;

  const _Instructions({required this.lines, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (i, line) in lines.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: deep(color),
                  child: Text(
                    '${i + 1}',
                    textScaler: TextScaler.noScaling,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    line,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                      color: AppColors.textColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  /// Oyunun simgesi. Bayrak değil: bayrak oyununda cevabı ele verirdi.
  final String emoji;
  final Color accent;
  final int done;
  final int total;

  const _ProgressHeader({
    required this.emoji,
    required this.accent,
    required this.done,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'İlerleme: $total adımın $done tanesi bitti',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 10),
            Expanded(
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: total == 0 ? 0 : done / total),
                duration: const Duration(milliseconds: 350),
                builder: (context, value, _) => LinearProgressIndicator(
                  value: value,
                  minHeight: 14,
                  borderRadius: BorderRadius.circular(7),
                  color: accent,
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '$done/$total',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: deep(accent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultView extends StatefulWidget {
  final ExplorerStop stop;
  final GameResult result;
  final int round;
  final Color accent;
  final VoidCallback onContinue;
  final VoidCallback onReplay;

  const _ResultView({
    required this.stop,
    required this.result,
    required this.round,
    required this.accent,
    required this.onContinue,
    required this.onReplay,
  });

  @override
  State<_ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<_ResultView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _stars = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  final ConfettiController _confetti =
      ConfettiController(duration: const Duration(milliseconds: 1500));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _stars.value = 1;
    } else {
      _stars.forward();
      _confetti.play();
    }
  }

  @override
  void dispose() {
    _stars.dispose();
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stars = widget.result.stars;
    final title = switch (stars) {
      3 => 'Muhteşem!',
      2 => 'Harika gidiyorsun!',
      _ => 'Aferin, bitirdin!',
    };
    final facts = widget.stop.funFacts;
    return Stack(
      children: [
        _CenteredScroll(
          child: SoftCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Semantics(
                  label: '3 yıldızdan $stars yıldız kazandın',
                  child: ExcludeSemantics(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < 3; i++)
                          if (i < stars)
                            ScaleTransition(
                              scale: CurvedAnimation(
                                parent: _stars,
                                curve: Interval(
                                  i * 0.25,
                                  min(1, i * 0.25 + 0.5),
                                  curve: Curves.elasticOut,
                                ),
                              ),
                              child: Icon(
                                Icons.star_rounded,
                                key: ValueKey('star-$i'),
                                size: i == 1 ? 84 : 68,
                                color: const Color(0xFFFFB300),
                              ),
                            )
                          else
                            Icon(
                              Icons.star_outline_rounded,
                              size: i == 1 ? 84 : 68,
                              color: AppColors.disabledColor,
                            ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: deep(widget.accent),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.result.score} puan topladın.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (stars < 3) ...[
                  const SizedBox(height: 4),
                  const Text(
                    'İstersen tekrar oyna, daha çok yıldız topla!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15),
                  ),
                ],
                if (facts.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: soft(AppColors.warningColor),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          '💡 Biliyor muydun?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          facts[(widget.round - 1 + widget.result.type.index) %
                              facts.length],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16, height: 1.3),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                BigButton(
                  label: 'Devam et',
                  icon: Icons.check_rounded,
                  color: widget.accent,
                  onPressed: widget.onContinue,
                ),
                const SizedBox(height: 6),
                TextButton.icon(
                  onPressed: widget.onReplay,
                  style: TextButton.styleFrom(
                    foregroundColor: deep(widget.accent),
                    minimumSize: const Size(140, 48),
                  ),
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text(
                    'Tekrar oyna',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: ExcludeSemantics(
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 14,
              gravity: 0.25,
              colors: const [
                AppColors.primaryColor,
                AppColors.secondaryColor,
                AppColors.tertiaryColor,
                AppColors.quaternaryColor,
                AppColors.quinaryColor,
                AppColors.warningColor,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
