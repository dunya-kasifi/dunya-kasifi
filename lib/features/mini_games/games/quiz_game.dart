import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/models/explorer_stop.dart';
import '../common/choice_game.dart';
import '../common/game_shell.dart';

/// Durağın bilgi soruları.
class QuizGame extends StatelessWidget {
  final ExplorerStop stop;
  final Random? random;

  const QuizGame({super.key, required this.stop, this.random});

  static const _accent = AppColors.quinaryColor;

  @override
  Widget build(BuildContext context) {
    return GameShell(
      stop: stop,
      type: GameType.quiz,
      emoji: '🧠',
      accent: _accent,
      steps: stop.quiz.length,
      instructions: const [
        'Soruyu oku ya da hoparlöre dokunup dinle.',
        'Doğru olduğunu düşündüğün cevaba dokun.',
        'Yanlış olursa üzülme, yeniden deneyebilirsin!',
      ],
      builder: (context, session) =>
          _QuizBody(stop: stop, session: session, random: random),
    );
  }
}

class _QuizBody extends StatefulWidget {
  final ExplorerStop stop;
  final GameSession session;
  final Random? random;

  const _QuizBody({
    required this.stop,
    required this.session,
    required this.random,
  });

  @override
  State<_QuizBody> createState() => _QuizBodyState();
}

class _QuizBodyState extends State<_QuizBody> {
  late final List<ChoiceQuestion> _questions = [
    for (final q in widget.stop.quiz) shuffledQuiz(q, widget.random),
  ];

  @override
  Widget build(BuildContext context) => ChoiceGameBody(
        questions: _questions,
        session: widget.session,
        accent: QuizGame._accent,
      );
}

/// Seçenekleri karıştırır, doğru cevabın yerini takip eder.
ChoiceQuestion shuffledQuiz(QuizQuestion question, [Random? random]) {
  final order = List.generate(question.options.length, (i) => i)
    ..shuffle(random);
  return ChoiceQuestion(
    prompt: PromptText(question.question),
    spokenText: question.question,
    options: [for (final i in order) ChoiceOption(question.options[i])],
    correctIndex: order.indexOf(question.correctIndex),
    explanation: question.explanation,
  );
}
