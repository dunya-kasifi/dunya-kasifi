import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/models/explorer_stop.dart';
import '../../../core/services/sound_service.dart';
import '../common/game_shell.dart';
import '../common/game_ui.dart';
import '../common/scoring.dart';

/// Kaç çift olacağı zorluğa göre artar: 4, 5, 6.
int memoryPairsFor(ExplorerStop stop) => min(
      4 + difficultyFor(stop).index,
      stop.landmarks.length + stop.culture.length,
    );

/// Durağın sembolleriyle hafıza kartları.
class MemoryGame extends StatelessWidget {
  final ExplorerStop stop;
  final Random? random;

  const MemoryGame({super.key, required this.stop, this.random});

  static const _accent = AppColors.tertiaryColor;

  @override
  Widget build(BuildContext context) {
    return GameShell(
      stop: stop,
      type: GameType.memory,
      emoji: '🃏',
      accent: _accent,
      steps: memoryPairsFor(stop),
      instructions: const [
        'Bir karta dokun ve resmi aklında tut.',
        'Aynı resmin eşini bulmaya çalış.',
        'Her çiftte bu şehirle ilgili yeni bir şey öğren!',
      ],
      builder: (context, session) =>
          _MemoryBody(stop: stop, session: session, random: random),
    );
  }
}

class _MemoryBody extends StatefulWidget {
  final ExplorerStop stop;
  final GameSession session;
  final Random? random;

  const _MemoryBody({
    required this.stop,
    required this.session,
    required this.random,
  });

  @override
  State<_MemoryBody> createState() => _MemoryBodyState();
}

class _MemoryBodyState extends State<_MemoryBody> {
  late final List<CultureCard> _cards;
  final List<int> _open = [];
  final Set<int> _matched = {};
  Timer? _closeTimer;
  int _moves = 0;
  CultureCard? _lastFound;

  int get _pairs => _cards.length ~/ 2;

  @override
  void initState() {
    super.initState();
    final all = [...widget.stop.landmarks, ...widget.stop.culture]
      ..shuffle(widget.random);
    final picked = all.take(memoryPairsFor(widget.stop));
    _cards = [...picked, ...picked]..shuffle(widget.random);
  }

  @override
  void dispose() {
    _closeTimer?.cancel();
    super.dispose();
  }

  void _closeOpen() {
    _closeTimer?.cancel();
    _closeTimer = null;
    _open.clear();
  }

  void _tap(int index) {
    if (_matched.contains(index)) return;
    // Açık kalmış uyumsuz iki kart varsa, beklemeden kapat ve devam et.
    if (_open.length == 2) {
      setState(_closeOpen);
    } else if (_open.contains(index)) {
      return;
    }
    playSfx(Sfx.tap);
    setState(() => _open.add(index));
    if (_open.length < 2) return;

    _moves++;
    final [first, second] = _open;
    if (identical(_cards[first], _cards[second])) {
      playSfx(Sfx.correct);
      setState(() {
        _matched.addAll(_open);
        _open.clear();
        _lastFound = _cards[first];
      });
      widget.session.reportProgress(_matched.length ~/ 2);
    } else {
      _closeTimer = Timer(const Duration(milliseconds: 1100), () {
        setState(_closeOpen);
      });
    }
  }

  void _finish() => widget.session.finish(
        stars: starsForMoves(_moves, _pairs),
        score: max(_pairs * 5, _pairs * 15 - (_moves - _pairs) * 2),
      );

  @override
  Widget build(BuildContext context) {
    final done = _matched.length == _cards.length;
    final found = _lastFound;
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: LayoutBuilder(builder: _buildGrid),
          ),
        ),
        FeedbackPanel(
          kind: found == null ? FeedbackKind.info : FeedbackKind.success,
          title: found == null ? null : '${found.emoji} ${found.title}',
          message: found?.description ?? 'Eş kartları bul!',
          actionLabel: done ? 'Bitir' : null,
          onAction: _finish,
          // Kartlar oyun sırasında yer değiştirmesin.
          textHeight: MediaQuery.textScalerOf(context).scale(92),
        ),
      ],
    );
  }

  Widget _buildGrid(BuildContext context, BoxConstraints box) {
    const gap = 8.0;
    // Kartların en büyük göründüğü sütun sayısını seç.
    var best = (columns: 2, side: 0.0, width: 0.0, height: 0.0);
    for (var columns = 2; columns <= 6; columns++) {
      final rows = (_cards.length / columns).ceil();
      final width = (box.maxWidth - gap * (columns - 1)) / columns;
      final height = (box.maxHeight - gap * (rows - 1)) / rows;
      final side = min(width, height);
      if (side > best.side) {
        best = (columns: columns, side: side, width: width, height: height);
      }
    }
    final width = min(best.width, best.side * 1.3);
    final height = min(best.height, best.side * 1.3);
    return Center(
      child: SizedBox(
        width: width * best.columns + gap * (best.columns - 1) + 0.01,
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final (i, card) in _cards.indexed)
              SizedBox(
                width: width,
                height: height,
                child: _MemoryTile(
                  key: ValueKey('card-$i'),
                  index: i,
                  card: card,
                  faceUp: _open.contains(i) || _matched.contains(i),
                  matched: _matched.contains(i),
                  onTap: () => _tap(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MemoryTile extends StatelessWidget {
  final int index;
  final CultureCard card;
  final bool faceUp;
  final bool matched;
  final VoidCallback onTap;

  const _MemoryTile({
    super.key,
    required this.index,
    required this.card,
    required this.faceUp,
    required this.matched,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: !matched,
      label: faceUp
          ? '${index + 1}. kart: ${card.title}${matched ? ', eşi bulundu' : ''}'
          : '${index + 1}. kart, kapalı',
      onTap: matched ? null : onTap,
      excludeSemantics: true,
      child: Material(
        color: matched
            ? soft(AppColors.successColor)
            : faceUp
                ? Colors.white
                : AppColors.tertiaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            width: 3,
            color: matched ? AppColors.successColor : Colors.white,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: matched ? null : onTap,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            transitionBuilder: (child, animation) =>
                ScaleTransition(scale: animation, child: child),
            child: Center(
              key: ValueKey(faceUp),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: FittedBox(
                  child: faceUp
                      ? Text(card.emoji, style: const TextStyle(fontSize: 48))
                      : const Icon(
                          Icons.question_mark_rounded,
                          size: 40,
                          color: Colors.white,
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
