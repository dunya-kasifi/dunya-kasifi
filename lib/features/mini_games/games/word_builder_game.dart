import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/data/stop_words.dart';
import '../../../core/models/explorer_stop.dart';
import '../../../core/services/sound_service.dart';
import '../common/choice_game.dart';
import '../common/game_shell.dart';
import '../common/game_ui.dart';
import '../common/scoring.dart';
import '../common/turkish_text.dart';
import 'word_puzzle.dart';

/// Durağın kelimeleri, kısadan uzuna.
List<WordClue> wordsFor(ExplorerStop stop) => [
      ...(stopWords[stop.id] ?? stopWords.values.first)
    ]..sort((a, b) => a.word.length.compareTo(b.word.length));

/// Karışık harflerden kelime kurma oyunu.
class WordBuilderGame extends StatelessWidget {
  final ExplorerStop stop;
  final Random? random;

  const WordBuilderGame({super.key, required this.stop, this.random});

  static const _accent = AppColors.quinaryColor;

  @override
  Widget build(BuildContext context) {
    final words = wordsFor(stop);
    return GameShell(
      stop: stop,
      type: GameType.wordBuilder,
      emoji: '🔤',
      accent: _accent,
      steps: words.length,
      instructions: const [
        'Resme bak ve ipucunu oku.',
        'Harflere sırayla dokunarak kelimeyi kur.',
        'Yanlış harfler geri gelir, doğrular yerinde kalır. Takılırsan ipucu al!',
      ],
      builder: (context, session) =>
          _WordBody(words: words, session: session, random: random),
    );
  }
}

class _WordBody extends StatefulWidget {
  final List<WordClue> words;
  final GameSession session;
  final Random? random;

  const _WordBody({
    required this.words,
    required this.session,
    required this.random,
  });

  @override
  State<_WordBody> createState() => _WordBodyState();
}

class _WordBodyState extends State<_WordBody> {
  late WordPuzzle _puzzle =
      WordPuzzle(widget.words.first.word, random: widget.random);
  int _index = 0;
  int _slips = 0;
  int _cleanWords = 0;
  bool _solved = false;
  bool _justMissed = false;

  WordClue get _clue => widget.words[_index];
  bool get _isLast => _index == widget.words.length - 1;

  void _afterMove() {
    final slipsBefore = _puzzle.slips;
    if (_puzzle.check()) {
      _solved = true;
      _slips += _puzzle.slips;
      if (_puzzle.slips == 0) _cleanWords++;
      playSfx(Sfx.correct);
      widget.session.reportProgress(_index + 1);
    } else if (_puzzle.slips > slipsBefore) {
      _justMissed = true;
      playSfx(Sfx.wrong);
    } else {
      playSfx(Sfx.tap);
    }
  }

  void _place(int tile) => setState(() {
        _justMissed = false;
        _puzzle.place(tile);
        _afterMove();
      });

  void _hint() => setState(() {
        _justMissed = false;
        _puzzle.hint();
        _afterMove();
      });

  void _clear(int slot) {
    playSfx(Sfx.tap);
    setState(() => _puzzle.clear(slot));
  }

  void _undo() => _clear(_puzzle.slots.lastIndexWhere((t) => t != null));

  void _next() {
    if (_isLast) {
      widget.session.finish(
        stars: starsForSlips(_slips),
        score: scoreFor(firstTry: _cleanWords, total: widget.words.length),
      );
      return;
    }
    playSfx(Sfx.tap);
    setState(() {
      _index++;
      _solved = false;
      _justMissed = false;
      _puzzle = WordPuzzle(_clue.word, random: widget.random);
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasLetters = _puzzle.slots.any((t) => t != null);
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              children: [
                SoftCard(
                  child: Column(
                    children: [
                      ExcludeSemantics(
                        child: Text(
                          _clue.emoji,
                          style: const TextStyle(fontSize: 56),
                        ),
                      ),
                      PromptText(_clue.clue, size: 18),
                      IconButton(
                        tooltip: 'İpucunu sesli oku',
                        constraints:
                            const BoxConstraints(minWidth: 48, minHeight: 48),
                        color: deep(WordBuilderGame._accent),
                        onPressed: () => speakText(_clue.clue),
                        icon: const Icon(Icons.volume_up_rounded),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _buildSlots(),
                const SizedBox(height: 18),
                if (!_solved) ...[
                  _buildTiles(),
                  const SizedBox(height: 14),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      _smallButton(
                        icon: Icons.backspace_rounded,
                        label: 'Geri al',
                        onPressed: hasLetters ? _undo : null,
                      ),
                      _smallButton(
                        icon: Icons.lightbulb_rounded,
                        label: 'İpucu',
                        onPressed: _hint,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
        if (_solved)
          FeedbackPanel(
            kind: FeedbackKind.success,
            title: 'Kelimeyi kurdun!',
            message: '${turkishUpper(_clue.word)}: ${_clue.clue}',
            actionLabel: _isLast ? 'Bitir' : 'Devam',
            onAction: _next,
          )
        else if (_justMissed)
          const FeedbackPanel(
            kind: FeedbackKind.encourage,
            message: 'Çok yaklaştın! Yanlış harfler geri geldi, tekrar dene.',
          ),
      ],
    );
  }

  Widget _smallButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
  }) =>
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: deep(WordBuilderGame._accent),
          backgroundColor: Colors.white,
          minimumSize: const Size(110, 48),
        ),
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      );

  Widget _buildSlots() => LayoutBuilder(
        builder: (context, box) {
          const gap = 6.0;
          final count = _puzzle.letters.length;
          final width = min(56.0, (box.maxWidth - gap * (count - 1)) / count);
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < count; i++) ...[
                if (i > 0) const SizedBox(width: gap),
                _buildSlot(i, width),
              ],
            ],
          );
        },
      );

  Widget _buildSlot(int slot, double width) {
    final tile = _puzzle.slots[slot];
    final onTap = tile == null || _solved ? null : () => _clear(slot);
    return Semantics(
      button: onTap != null,
      label: tile == null
          ? '${slot + 1}. kutu boş'
          : '${slot + 1}. kutu: ${_puzzle.tiles[tile]}',
      hint: onTap == null ? null : 'Harfi geri almak için dokun',
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        key: ValueKey('slot-$slot'),
        color: _solved
            ? soft(AppColors.successColor)
            : tile == null
                ? Colors.white70
                : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            width: 2.5,
            color: _solved ? AppColors.successColor : WordBuilderGame._accent,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: width,
            height: 58,
            child: tile == null ? null : _letter(_puzzle.tiles[tile]),
          ),
        ),
      ),
    );
  }

  Widget _buildTiles() => Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 10,
        children: [
          for (final (i, letter) in _puzzle.tiles.indexed)
            _buildTile(i, letter),
        ],
      );

  Widget _buildTile(int index, String letter) {
    final used = _puzzle.isUsed(index);
    final onTap = used ? null : () => _place(index);
    return Semantics(
      button: true,
      enabled: !used,
      label: '$letter harfi',
      onTap: onTap,
      excludeSemantics: true,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: used ? 0.25 : 1,
        child: Material(
          key: ValueKey('tile-$index'),
          color: AppColors.warningColor,
          elevation: used ? 0 : 3,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(width: 60, height: 60, child: _letter(letter)),
          ),
        ),
      ),
    );
  }

  Widget _letter(String letter) => Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            letter,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textColor,
            ),
          ),
        ),
      );
}
