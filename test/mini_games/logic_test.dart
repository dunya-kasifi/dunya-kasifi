import 'dart:math';

import 'package:dunya_kasifi/core/data/stops.dart';
import 'package:dunya_kasifi/features/mini_games/common/scoring.dart';
import 'package:dunya_kasifi/features/mini_games/common/turkish_text.dart';
import 'package:dunya_kasifi/features/mini_games/games/cloud_colors.dart';
import 'package:dunya_kasifi/features/mini_games/games/flag_data.dart';
import 'package:dunya_kasifi/features/mini_games/games/quiz_game.dart';
import 'package:dunya_kasifi/features/mini_games/games/sky_math_problems.dart';
import 'package:dunya_kasifi/features/mini_games/games/weather_data.dart';
import 'package:dunya_kasifi/features/mini_games/games/word_puzzle.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Türkçe harfler', () {
    test('i ve ı doğru büyür ve küçülür', () {
      expect(turkishUpper('simit'), 'SİMİT');
      expect(turkishUpper('fıstık'), 'FISTIK');
      expect(turkishUpper('ışık içi çöğüş'), 'IŞIK İÇİ ÇÖĞÜŞ');
      expect(turkishLower('IĞDIR İZMİR'), 'ığdır izmir');
      for (final word in ['incir', 'bakır', 'şelale', 'yörük']) {
        expect(turkishLower(turkishUpper(word)), word);
      }
    });

    test('harfler tek tek ayrılır', () {
      expect(turkishLetters('incir'), ['İ', 'N', 'C', 'İ', 'R']);
      expect(turkishLetters('kapı'), ['K', 'A', 'P', 'I']);
    });
  });

  group('yıldızlar', () {
    test('doğruluk', () {
      expect(starsForAccuracy(5, 5), 3);
      expect(starsForAccuracy(4, 5), 3);
      expect(starsForAccuracy(3, 5), 2);
      expect(starsForAccuracy(2, 5), 1);
      expect(starsForAccuracy(0, 5), 1);
      expect(starsForAccuracy(0, 0), 1);
    });

    test('hata sayısı', () {
      expect([0, 1, 2, 4, 5, 99].map(starsForSlips), [3, 3, 2, 2, 1, 1]);
    });

    test('hafıza hamleleri', () {
      expect(starsForMoves(4, 4), 3);
      expect(starsForMoves(9, 4), 3);
      expect(starsForMoves(10, 4), 2);
      expect(starsForMoves(14, 4), 2);
      expect(starsForMoves(15, 4), 1);
    });

    test('puan', () {
      expect(scoreFor(firstTry: 5, total: 5), 50);
      expect(scoreFor(firstTry: 0, total: 5), 25);
    });
  });

  test('zorluk yolculuk boyunca hiç azalmaz', () {
    final levels = allStops.map((s) => difficultyFor(s).index).toList();
    expect(levels, [...levels]..sort());
    expect(levels.toSet(), {0, 1, 2});
    expect(difficultyAt(-1, 24), Difficulty.easy);
  });

  test('matematik soruları doğru, tekrarsız ve seçenekleri geçerli', () {
    for (final difficulty in Difficulty.values) {
      for (var seed = 0; seed < 100; seed++) {
        final problems = buildMathProblems(difficulty, random: Random(seed));
        expect(problems, hasLength(skyMathRounds));
        expect(problems.map((p) => p.text).toSet(), hasLength(skyMathRounds));
        for (final p in problems) {
          expect(p.options, hasLength(4));
          expect(p.options.toSet(), hasLength(4));
          expect(p.options, contains(p.answer));
          expect(p.options.every((o) => o >= 0), isTrue);
          expect(p.a, greaterThan(0));
          expect(p.b, greaterThan(0));
          expect(p.strategy, isNotEmpty);
          if (difficulty == Difficulty.easy) {
            expect(p.answer, lessThanOrEqualTo(20));
          }
          expect(p.answer, lessThanOrEqualTo(100));
        }
      }
    }
  });

  test('hava turları tam, tekrarsız', () {
    for (final difficulty in Difficulty.values) {
      for (var seed = 0; seed < 30; seed++) {
        final rounds = buildWeatherRounds(difficulty, random: Random(seed));
        expect(rounds, hasLength(weatherRounds));
        expect(rounds.toSet(), hasLength(weatherRounds));
      }
    }
    for (final s in [...clueScenarios, ...actionScenarios]) {
      expect(s.options.map((o) => o.$2).toSet(), hasLength(4));
      expect(s.explanation, isNotEmpty);
    }
  });

  group('bayraklar', () {
    test('bütün durakların ülkesi listede ve adı aynı', () {
      for (final stop in allStops) {
        final country = countries.singleWhere((c) => c.flag == stop.flagEmoji);
        expect(country.name, stop.country);
      }
      expect(countries.map((c) => c.name).toSet(), hasLength(countries.length));
    });

    test('turlar durağın ülkesiyle başlar ve cevaplar tekrarlanmaz', () {
      for (final stop in allStops) {
        final rounds = buildFlagRounds(stop, random: Random(1));
        final easy = difficultyFor(stop) == Difficulty.easy;
        expect(rounds, hasLength(easy ? 5 : 6));
        expect(rounds.first.answer.flag, stop.flagEmoji);
        expect(rounds.map((r) => r.answer).toSet(), hasLength(rounds.length));
        for (final r in rounds) {
          expect(r.options.toSet(), hasLength(easy ? 3 : 4));
          expect(r.options, contains(r.answer));
        }
      }
    });
  });

  test('karıştırılan soruda doğru cevap korunur', () {
    for (final q in allStops.expand((s) => s.quiz)) {
      final shuffled = shuffledQuiz(q, Random(3));
      expect(
        shuffled.options[shuffled.correctIndex].label,
        q.options[q.correctIndex],
      );
    }
  });

  test('boya karışımları', () {
    expect(mixPaints({}), isNull);
    expect(mixPaints({PaintPot.red}), CloudColor.red);
    expect(mixPaints({PaintPot.yellow, PaintPot.red}), CloudColor.orange);
    expect(mixPaints({PaintPot.blue, PaintPot.yellow}), CloudColor.green);
    expect(mixPaints({PaintPot.blue, PaintPot.red}), CloudColor.purple);
    // İkili her seçimin bir sonucu var.
    for (final a in PaintPot.values) {
      for (final b in PaintPot.values) {
        expect(mixPaints({a, b}), isNotNull);
      }
    }
    for (final d in Difficulty.values) {
      final targets = buildCloudTargets(d);
      expect(targets.toSet(), hasLength(cloudRounds));
    }
  });

  group('kelime bulmacası', () {
    int tileFor(WordPuzzle p, String letter) => List.generate(
          p.tiles.length,
          (i) => i,
        ).firstWhere((i) => p.tiles[i] == letter && !p.isUsed(i));

    test('taşlar kelimenin harfleri, ama karışık', () {
      for (var seed = 0; seed < 50; seed++) {
        final p = WordPuzzle('incir', random: Random(seed));
        expect([...p.tiles]..sort(), [...p.letters]..sort());
        expect(p.tiles, isNot(p.letters));
      }
    });

    test('aynı harfin hangi taşı olduğu önemli değil', () {
      final p = WordPuzzle('incir', random: Random(2));
      final lastI = p.tiles.lastIndexOf('İ');
      p.place(lastI);
      for (final letter in ['N', 'C', 'İ', 'R']) {
        expect(p.check(), isFalse);
        p.place(tileFor(p, letter));
      }
      expect(p.check(), isTrue);
      expect(p.slips, 0);
    });

    test('yanlış harfler geri gelir, doğrular kalır', () {
      final p = WordPuzzle('kale', random: Random(1));
      for (final letter in ['K', 'A', 'E', 'L']) {
        p.place(tileFor(p, letter));
      }
      expect(p.check(), isFalse);
      expect(p.slips, 1);
      expect(p.isRight(0) && p.isRight(1), isTrue);
      expect(p.slots.sublist(2), [null, null]);
    });

    test('yalnız ipucuyla da her kelime biter', () {
      for (final word in ['simit', 'patates', 'fıstık', 'papağan']) {
        for (var seed = 0; seed < 20; seed++) {
          final p = WordPuzzle(word, random: Random(seed));
          // Önce rastgele taşlar yerleşsin.
          p.place(0);
          p.place(1);
          for (var i = 0; i < word.length && !p.isSolved; i++) {
            p.hint();
          }
          expect(p.check(), isTrue, reason: '$word $seed');
          final used = p.slots.toSet();
          expect(used, hasLength(word.length));
        }
      }
    });
  });
}
