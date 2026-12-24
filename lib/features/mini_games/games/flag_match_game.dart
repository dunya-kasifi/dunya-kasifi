import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/models/explorer_stop.dart';
import '../common/choice_game.dart';
import '../common/game_shell.dart';
import '../common/scoring.dart';
import 'flag_data.dart';

/// Bayrakları ülkeleriyle eşleştirme oyunu.
class FlagMatchGame extends StatelessWidget {
  final ExplorerStop stop;
  final Random? random;

  const FlagMatchGame({super.key, required this.stop, this.random});

  static const _accent = AppColors.quaternaryColor;

  @override
  Widget build(BuildContext context) {
    return GameShell(
      stop: stop,
      type: GameType.flagMatch,
      emoji: '🚩',
      accent: _accent,
      steps: difficultyFor(stop) == Difficulty.easy ? 5 : 6,
      instructions: const [
        'Bayrağa dikkatlice bak.',
        'Hangi ülkenin bayrağı olduğunu bul. Bazen de ülkenin bayrağını seç.',
        'Her doğru cevapta bir başkent öğren!',
      ],
      builder: (context, session) =>
          _FlagBody(stop: stop, session: session, random: random),
    );
  }
}

class _FlagBody extends StatefulWidget {
  final ExplorerStop stop;
  final GameSession session;
  final Random? random;

  const _FlagBody({
    required this.stop,
    required this.session,
    required this.random,
  });

  @override
  State<_FlagBody> createState() => _FlagBodyState();
}

class _FlagBodyState extends State<_FlagBody> {
  late final List<ChoiceQuestion> _questions = [
    for (final round in buildFlagRounds(widget.stop, random: widget.random))
      _question(round),
  ];

  static ChoiceQuestion _question(FlagRound round) {
    final answer = round.answer;
    return ChoiceQuestion(
      prompt: round.pickFlag
          ? Column(
              children: [
                const PromptText('Bu ülkenin bayrağı hangisi?', size: 18),
                const SizedBox(height: 6),
                PromptText(answer.name, size: 26),
              ],
            )
          : Column(
              children: [
                const PromptText('Bu bayrak hangi ülkenin?', size: 18),
                Semantics(
                  label: 'Bayrak resmi',
                  excludeSemantics: true,
                  child:
                      Text(answer.flag, style: const TextStyle(fontSize: 72)),
                ),
              ],
            ),
      bigOptions: round.pickFlag,
      options: [
        for (final (i, c) in round.options.indexed)
          round.pickFlag
              ? ChoiceOption('${i + 1}. bayrak', emoji: c.flag)
              : ChoiceOption(c.name),
      ],
      correctIndex: round.options.indexOf(answer),
      explanation:
          '${answer.flag} ${answer.name}. Başkenti: ${answer.capital}.',
    );
  }

  @override
  Widget build(BuildContext context) => ChoiceGameBody(
        questions: _questions,
        session: widget.session,
        accent: FlagMatchGame._accent,
      );
}
