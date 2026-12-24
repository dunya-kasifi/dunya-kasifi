import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/services/sound_service.dart';
import 'game_shell.dart';
import 'game_ui.dart';
import 'scoring.dart';

class ChoiceOption {
  final String label;

  /// Yazının önünde (ya da [ChoiceQuestion.bigOptions] ise tek başına) görünür.
  final String? emoji;

  const ChoiceOption(this.label, {this.emoji});
}

/// Çoktan seçmeli bir tur.
class ChoiceQuestion {
  final Widget prompt;

  /// Verilirse soruyu sesli okuyan düğme çıkar.
  final String? spokenText;
  final List<ChoiceOption> options;
  final int correctIndex;

  /// Doğru cevaptan sonra gösterilir.
  final String explanation;

  /// İlk yanlıştan sonra sorunun altında beliren yardım.
  final Widget? hint;

  /// Seçenekler iki sütunda ve büyük gösterilir (sayılar, bayraklar).
  final bool bigOptions;

  const ChoiceQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.spokenText,
    this.hint,
    this.bigOptions = false,
  });
}

/// Soru metni için ortak biçim.
class PromptText extends StatelessWidget {
  final String text;
  final double size;

  const PromptText(this.text, {super.key, this.size = 20});

  @override
  Widget build(BuildContext context) => Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: size,
          fontWeight: FontWeight.w700,
          height: 1.3,
          color: AppColors.textColor,
        ),
      );
}

/// Çoktan seçmeli oyunların gövdesi. Yanlış cevap cezalandırılmaz: seçenek
/// solar, yardım belirir ve çocuk doğruyu bulana kadar dener.
class ChoiceGameBody extends StatefulWidget {
  final List<ChoiceQuestion> questions;
  final GameSession session;
  final Color accent;

  /// Soruların üstünde duran, ilerlemeyi canlandıran isteğe bağlı bölüm.
  final Widget Function(BuildContext context, int solved)? header;

  const ChoiceGameBody({
    super.key,
    required this.questions,
    required this.session,
    required this.accent,
    this.header,
  });

  @override
  State<ChoiceGameBody> createState() => _ChoiceGameBodyState();
}

class _ChoiceGameBodyState extends State<ChoiceGameBody> {
  int _index = 0;
  int _firstTry = 0;
  bool _solved = false;
  final Set<int> _wrong = {};

  ChoiceQuestion get _question => widget.questions[_index];
  bool get _isLast => _index == widget.questions.length - 1;

  void _pick(int option) {
    if (_solved || _wrong.contains(option)) return;
    if (option != _question.correctIndex) {
      playSfx(Sfx.wrong);
      setState(() => _wrong.add(option));
      return;
    }
    playSfx(Sfx.correct);
    setState(() {
      _solved = true;
      if (_wrong.isEmpty) _firstTry++;
    });
    widget.session.reportProgress(_index + 1);
  }

  void _next() {
    stopSpeaking();
    if (_isLast) {
      final total = widget.questions.length;
      widget.session.finish(
        stars: starsForAccuracy(_firstTry, total),
        score: scoreFor(firstTry: _firstTry, total: total),
      );
      return;
    }
    playSfx(Sfx.tap);
    setState(() {
      _index++;
      _solved = false;
      _wrong.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _question;
    return Column(
      children: [
        if (widget.header != null)
          widget.header!(context, _index + (_solved ? 1 : 0)),
        Expanded(
          child: SingleChildScrollView(
            key: ValueKey(_index),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  children: [
                    SoftCard(
                      child: Column(
                        children: [
                          question.prompt,
                          if (question.spokenText != null)
                            IconButton(
                              tooltip: 'Soruyu sesli oku',
                              constraints: const BoxConstraints(
                                minWidth: 48,
                                minHeight: 48,
                              ),
                              color: deep(widget.accent),
                              onPressed: () => speakText(question.spokenText!),
                              icon: const Icon(Icons.volume_up_rounded),
                            ),
                          if (_wrong.isNotEmpty &&
                              !_solved &&
                              question.hint != null) ...[
                            const SizedBox(height: 10),
                            question.hint!,
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _buildOptions(question),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (_solved)
          FeedbackPanel(
            kind: FeedbackKind.success,
            title: _wrong.isEmpty ? 'Doğru, süpersin!' : 'İşte bu, buldun!',
            message: question.explanation,
            actionLabel: _isLast ? 'Bitir' : 'Devam',
            onAction: _next,
          )
        else if (_wrong.isNotEmpty)
          const FeedbackPanel(
            kind: FeedbackKind.encourage,
            message: 'Neredeyse! Bir daha dene, yapabilirsin.',
          ),
      ],
    );
  }

  Widget _buildOptions(ChoiceQuestion question) {
    final buttons = [
      for (final (i, option) in question.options.indexed)
        _OptionButton(
          key: ValueKey('option-$i'),
          option: option,
          big: question.bigOptions,
          accent: widget.accent,
          isCorrect: _solved && i == question.correctIndex,
          isWrong: _wrong.contains(i),
          onTap: _solved || _wrong.contains(i) ? null : () => _pick(i),
        ),
    ];
    if (!question.bigOptions) {
      return Column(
        children: [
          for (final button in buttons)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SizedBox(width: double.infinity, child: button),
            ),
        ],
      );
    }
    return Column(
      children: [
        for (var i = 0; i < buttons.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Expanded(child: buttons[i]),
                const SizedBox(width: 12),
                Expanded(
                  child: i + 1 < buttons.length
                      ? buttons[i + 1]
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _OptionButton extends StatelessWidget {
  final ChoiceOption option;
  final bool big;
  final Color accent;
  final bool isCorrect;
  final bool isWrong;
  final VoidCallback? onTap;

  const _OptionButton({
    super.key,
    required this.option,
    required this.big,
    required this.accent,
    required this.isCorrect,
    required this.isWrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final emoji = option.emoji;
    final status = isCorrect
        ? ', doğru cevap'
        : isWrong
            ? ', denendi, doğru değil'
            : '';
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: '${option.label}$status',
      onTap: onTap,
      excludeSemantics: true,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: isWrong ? 0.45 : 1,
        child: Material(
          color: isCorrect ? soft(AppColors.successColor) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              width: isCorrect ? 3 : 2,
              color: isCorrect
                  ? AppColors.successColor
                  : isWrong
                      ? AppColors.disabledColor
                      : accent,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              constraints: BoxConstraints(minHeight: big ? 76 : 56),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              alignment: Alignment.center,
              child: big
                  ? FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        emoji ?? option.label,
                        style: TextStyle(
                          fontSize: emoji == null ? 30 : 48,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textColor,
                        ),
                      ),
                    )
                  : Row(
                      children: [
                        if (emoji != null) ...[
                          Text(emoji, style: const TextStyle(fontSize: 26)),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: Text(
                            option.label,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                        if (isCorrect)
                          Icon(
                            Icons.check_circle_rounded,
                            color: deep(AppColors.successColor),
                          ),
                        if (isWrong)
                          const Icon(Icons.close_rounded, color: Colors.grey),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
