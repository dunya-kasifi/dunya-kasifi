import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/models/explorer_stop.dart';
import '../common/choice_game.dart';
import '../common/game_shell.dart';
import '../common/game_ui.dart';
import '../common/scoring.dart';
import 'weather_data.dart';

/// İpuçlarını okuyup havayı tahmin etme oyunu.
class WeatherGame extends StatelessWidget {
  final ExplorerStop stop;
  final Random? random;

  const WeatherGame({super.key, required this.stop, this.random});

  static const _accent = AppColors.secondaryColor;

  @override
  Widget build(BuildContext context) {
    return GameShell(
      stop: stop,
      type: GameType.weather,
      emoji: '🌦️',
      accent: _accent,
      steps: weatherRounds,
      instructions: const [
        'Hava istasyonundaki ipuçlarını incele.',
        'Havanın nasıl olduğunu tahmin et.',
        'Bazen de havaya göre ne yapacağını seç.',
      ],
      builder: (context, session) => _WeatherBody(
        difficulty: difficultyFor(stop),
        session: session,
        random: random,
      ),
    );
  }
}

class _WeatherBody extends StatefulWidget {
  final Difficulty difficulty;
  final GameSession session;
  final Random? random;

  const _WeatherBody({
    required this.difficulty,
    required this.session,
    required this.random,
  });

  @override
  State<_WeatherBody> createState() => _WeatherBodyState();
}

class _WeatherBodyState extends State<_WeatherBody> {
  late final List<ChoiceQuestion> _questions = [
    for (final s
        in buildWeatherRounds(widget.difficulty, random: widget.random))
      _question(s),
  ];

  ChoiceQuestion _question(WeatherScenario scenario) {
    final answer = scenario.options.first;
    final count = widget.difficulty == Difficulty.easy ? 3 : 4;
    final options = scenario.options.take(count).toList()
      ..shuffle(widget.random);
    return ChoiceQuestion(
      prompt: Column(
        children: [
          for (final (emoji, text) in scenario.clues)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: soft(AppColors.primaryColor),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: Text(emoji, style: const TextStyle(fontSize: 28)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      text,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          PromptText(scenario.question),
        ],
      ),
      spokenText:
          [...scenario.clues.map((c) => c.$2), scenario.question].join(' '),
      options: [
        for (final (emoji, text) in options) ChoiceOption(text, emoji: emoji)
      ],
      correctIndex: options.indexOf(answer),
      explanation: scenario.explanation,
    );
  }

  @override
  Widget build(BuildContext context) => ChoiceGameBody(
        questions: _questions,
        session: widget.session,
        accent: WeatherGame._accent,
      );
}
