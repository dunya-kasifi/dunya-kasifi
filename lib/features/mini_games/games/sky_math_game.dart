import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/models/explorer_stop.dart';
import '../common/choice_game.dart';
import '../common/game_shell.dart';
import '../common/game_ui.dart';
import '../common/scoring.dart';
import 'sky_math_problems.dart';

/// Her doğru işlemde uçağın hedefe yaklaştığı matematik yarışı.
class SkyMathGame extends StatelessWidget {
  final ExplorerStop stop;
  final Random? random;

  const SkyMathGame({super.key, required this.stop, this.random});

  static const _accent = AppColors.primaryColor;

  @override
  Widget build(BuildContext context) {
    return GameShell(
      stop: stop,
      type: GameType.skyMath,
      emoji: '✈️',
      accent: _accent,
      steps: skyMathRounds,
      instructions: const [
        'İşlemin sonucunu bul ve doğru sayıya dokun.',
        'Her doğru cevapta uçağın ileri uçar.',
        'Takılırsan bir ipucu görünür. Acele etme, süre yok!',
      ],
      builder: (context, session) => _SkyMathBody(
        difficulty: difficultyFor(stop),
        session: session,
        random: random,
      ),
    );
  }
}

class _SkyMathBody extends StatefulWidget {
  final Difficulty difficulty;
  final GameSession session;
  final Random? random;

  const _SkyMathBody({
    required this.difficulty,
    required this.session,
    required this.random,
  });

  @override
  State<_SkyMathBody> createState() => _SkyMathBodyState();
}

class _SkyMathBodyState extends State<_SkyMathBody> {
  late final List<ChoiceQuestion> _questions = [
    for (final p in buildMathProblems(widget.difficulty, random: widget.random))
      ChoiceQuestion(
        prompt: Semantics(
          label: p.spoken,
          excludeSemantics: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: PromptText(p.text, size: 40),
          ),
        ),
        spokenText: p.spoken,
        bigOptions: true,
        options: [for (final o in p.options) ChoiceOption('$o')],
        correctIndex: p.options.indexOf(p.answer),
        explanation:
            '${p.text.replaceAll('?', '${p.answer}')}  Uçağın ilerledi!',
        hint: _MathHint(problem: p),
      ),
  ];

  @override
  Widget build(BuildContext context) => ChoiceGameBody(
        questions: _questions,
        session: widget.session,
        accent: SkyMathGame._accent,
        header: (context, solved) =>
            _PlaneTrack(progress: solved / skyMathRounds),
      );
}

class _PlaneTrack extends StatelessWidget {
  final double progress;

  const _PlaneTrack({required this.progress});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: MediaQuery.withNoTextScaling(
        child: Container(
          height: 56,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF81D4FA), Color(0xFFE1F5FE)],
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Stack(
            children: [
              const Align(
                alignment: Alignment(-0.45, -0.7),
                child: Text('☁️', style: TextStyle(fontSize: 18)),
              ),
              const Align(
                alignment: Alignment(0.35, 0.8),
                child: Text('☁️', style: TextStyle(fontSize: 22)),
              ),
              const Align(
                alignment: Alignment.centerRight,
                child: Text('🏁', style: TextStyle(fontSize: 24)),
              ),
              AnimatedAlign(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOutCubic,
                alignment: Alignment(progress * 1.7 - 1, 0),
                child: RotatedBox(
                  quarterTurns: 1,
                  child: Icon(
                    Icons.flight_rounded,
                    size: 34,
                    color: deep(AppColors.tertiaryColor),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Küçük sayılarda sayılabilen toplar, büyüklerde çözüm yolu gösterir.
class _MathHint extends StatelessWidget {
  final MathProblem problem;

  const _MathHint({required this.problem});

  @override
  Widget build(BuildContext context) {
    final p = problem;
    final drawable = p.op != MathOp.multiply && p.a <= 20 && p.b <= 10;
    return Column(
      children: [
        if (drawable)
          ExcludeSemantics(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 4,
              runSpacing: 4,
              children: [
                for (var i = 0; i < (p.op == MathOp.add ? p.a + p.b : p.a); i++)
                  _dot(
                    second: p.op == MathOp.add && i >= p.a,
                    removed: p.op == MathOp.subtract && i >= p.a - p.b,
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Text(
          drawable && p.op == MathOp.subtract
              ? 'Çarpı konmayan topları say.'
              : drawable
                  ? 'Bütün topları say.'
                  : p.strategy,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _dot({required bool second, required bool removed}) => Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: removed
              ? const Color(0xFFE0E0E0)
              : second
                  ? AppColors.tertiaryColor
                  : AppColors.primaryColor,
        ),
        child: removed
            ? const Icon(Icons.close_rounded, size: 18, color: Colors.black54)
            : null,
      );
}
