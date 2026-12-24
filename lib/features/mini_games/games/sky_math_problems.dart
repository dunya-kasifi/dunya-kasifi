import 'dart:math';

import '../common/scoring.dart';

enum MathOp { add, subtract, multiply }

class MathProblem {
  final int a;
  final int b;
  final MathOp op;
  final List<int> options;

  const MathProblem({
    required this.a,
    required this.b,
    required this.op,
    required this.options,
  });

  int get answer => switch (op) {
        MathOp.add => a + b,
        MathOp.subtract => a - b,
        MathOp.multiply => a * b,
      };

  String get text {
    final sign = switch (op) {
      MathOp.add => '+',
      MathOp.subtract => '−',
      MathOp.multiply => '×',
    };
    return '$a $sign $b = ?';
  }

  String get spoken {
    final word = switch (op) {
      MathOp.add => 'artı',
      MathOp.subtract => 'eksi',
      MathOp.multiply => 'çarpı',
    };
    return '$a $word $b kaç eder?';
  }

  /// Adım adım çözüm ipucu (sonucu söylemez).
  String get strategy {
    final tens = b ~/ 10 * 10;
    final ones = b % 10;
    switch (op) {
      case MathOp.add:
        if (b <= 10) return '$a sayısından başla, $b adım ileri say.';
        return ones == 0
            ? 'Önce onlukları topla, sonra birlikleri ekle.'
            : 'Önce $tens ekle: ${a + tens}. Sonra $ones daha ekle.';
      case MathOp.subtract:
        if (b <= 10) return '$a sayısından başla, $b adım geri say.';
        return ones == 0
            ? 'Yalnızca onlukları çıkar, birlikler aynı kalır.'
            : 'Önce $tens çıkar: ${a - tens}. Sonra $ones daha çıkar.';
      case MathOp.multiply:
        return '$a tane $b topla: ${List.filled(a, b).join(' + ')}';
    }
  }
}

const int skyMathRounds = 8;

/// Tekrarsız, giderek zorlaşan [skyMathRounds] işlem.
List<MathProblem> buildMathProblems(Difficulty difficulty, {Random? random}) {
  final rng = random ?? Random();
  final problems = <MathProblem>[];
  final seen = <String>{};
  while (problems.length < skyMathRounds) {
    final secondHalf = problems.length >= skyMathRounds ~/ 2;
    final (a, b, op) = _operands(difficulty, secondHalf, rng);
    final answer = switch (op) {
      MathOp.add => a + b,
      MathOp.subtract => a - b,
      MathOp.multiply => a * b,
    };
    if (!seen.add('$a$op$b')) continue;
    problems.add(
      MathProblem(a: a, b: b, op: op, options: _options(answer, rng)),
    );
  }
  return problems;
}

int _between(Random rng, int min, int max) => min + rng.nextInt(max - min + 1);

(int, int, MathOp) _operands(
    Difficulty difficulty, bool secondHalf, Random rng) {
  final add = rng.nextBool();
  switch (difficulty) {
    case Difficulty.easy:
      final limit = secondHalf ? 20 : 10;
      final sum = _between(rng, secondHalf ? 11 : 3, limit);
      final part = _between(rng, max(1, sum - 10), min(10, sum - 1));
      return add
          ? (part, sum - part, MathOp.add)
          : (sum, part, MathOp.subtract);
    case Difficulty.medium:
      final b = secondHalf ? _between(rng, 11, 19) : _between(rng, 2, 9);
      final a = _between(rng, 20, 45);
      return (a, b, add ? MathOp.add : MathOp.subtract);
    case Difficulty.hard:
      if (secondHalf) {
        const tables = [2, 3, 4, 5, 10];
        return (
          _between(rng, 2, 6),
          tables[rng.nextInt(tables.length)],
          MathOp.multiply,
        );
      }
      final a = _between(rng, 40, 60);
      final b = _between(rng, 11, 39);
      return (a, b, add ? MathOp.add : MathOp.subtract);
  }
}

/// Doğru cevap ve ona yakın, farklı, negatif olmayan üç sayı.
List<int> _options(int answer, Random rng) {
  final offsets = [-10, -3, -2, -1, 1, 2, 3, 10]..shuffle(rng);
  return [
    answer,
    ...offsets.map((o) => answer + o).where((v) => v >= 0).take(3),
  ]..shuffle(rng);
}
