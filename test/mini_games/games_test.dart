import 'package:dunya_kasifi/core/data/stops.dart';
import 'package:dunya_kasifi/core/models/explorer_stop.dart';
import 'package:dunya_kasifi/core/services/sound_service.dart';
import 'package:dunya_kasifi/features/mini_games/common/scoring.dart';
import 'package:dunya_kasifi/features/mini_games/common/turkish_text.dart';
import 'package:dunya_kasifi/features/mini_games/game_launcher.dart';
import 'package:dunya_kasifi/features/mini_games/games/cloud_colors.dart';
import 'package:dunya_kasifi/features/mini_games/games/flag_data.dart';
import 'package:dunya_kasifi/features/mini_games/games/memory_game.dart';
import 'package:dunya_kasifi/features/mini_games/games/weather_data.dart';
import 'package:dunya_kasifi/features/mini_games/games/word_builder_game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers.dart';

/// Kolay, orta ve zor düzeyden birer durak.
final _stops = [allStops.first, allStops[12], allStops.last];

/// launchGame'in döndürdüğü değer; "bitmedi" ile null ayrılabilsin diye.
class _Launch {
  bool closed = false;
  GameResult? result;
}

/// 360x640 dp ekran ve 1.3 yazı ölçeğinde oyunu açar.
Future<_Launch> _open(
  WidgetTester tester,
  ExplorerStop stop,
  GameType type, {
  SoundService? sound,
}) async {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  addTearDown(Get.reset);
  Get.put(sound ?? SoundService());

  await tester.pumpWidget(
    GetMaterialApp(
      theme: ThemeData(fontFamily: 'Quicksand'),
      home: const Scaffold(body: Text('harita')),
    ),
  );
  final launch = _Launch();
  launchGame(stop, type).then((r) {
    launch
      ..closed = true
      ..result = r;
  });
  await _settle(tester);
  expect(find.text(gameTitle(type)), findsOneWidget);
  return launch;
}

/// Konfeti sürekli çizdiği için pumpAndSettle yerine sabit süre ilerletir.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 700));
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await _settle(tester);
}

Future<void> _tapText(WidgetTester tester, String text) =>
    _tap(tester, find.text(text));

bool _shows(String text) => find.text(text).evaluate().isNotEmpty;

/// "Devam" ya da "Bitir" düğmesine basar.
Future<void> _advance(WidgetTester tester) =>
    _tapText(tester, _shows('Bitir') ? 'Bitir' : 'Devam');

Future<void> _finishAndCheck(
  WidgetTester tester,
  _Launch launch,
  GameType type, {
  int? stars,
}) async {
  expect(find.text('Devam et'), findsOneWidget);
  expect(launch.closed, isFalse);
  await tester.pump(const Duration(seconds: 2));
  await _tapText(tester, 'Devam et');
  expect(launch.closed, isTrue);
  expect(launch.result, isNotNull);
  expect(launch.result!.type, type);
  expect(launch.result!.score, greaterThan(0));
  if (stars != null) expect(launch.result!.stars, stars);
  expect(find.text('harita'), findsOneWidget);
}

Finder _option(int index) => find.byKey(ValueKey('option-$index'));

/// Çoktan seçmeli oyunu, hep doğru seçeneğe basarak oynar.
Future<void> _playChoices(
  WidgetTester tester,
  int rounds,
  Finder Function() correct,
) async {
  for (var i = 0; i < rounds; i++) {
    await _tap(tester, correct());
    expect(find.byIcon(Icons.arrow_forward_rounded), findsOneWidget);
    await _advance(tester);
  }
}

/// Ekrandaki "a + b = ?" işlemini çözer.
int _solveMath() {
  final pattern = RegExp(r'^(\d+) ([+−×]) (\d+) = \?$');
  final text = find
      .byWidgetPredicate((w) => w is Text && pattern.hasMatch(w.data ?? ''))
      .evaluate()
      .single
      .widget as Text;
  final m = pattern.firstMatch(text.data!)!;
  final a = int.parse(m[1]!);
  final b = int.parse(m[3]!);
  return switch (m[2]) { '+' => a + b, '−' => a - b, _ => a * b };
}

Future<void> _paintCloud(WidgetTester tester) async {
  final target = CloudColor.values.firstWhere(
    (c) => _shows('Bulutu ${c.label} yap!'),
  );
  for (final pot in target.recipe) {
    await _tap(tester, find.byKey(ValueKey('pot-${pot.name}')));
  }
  final box = tester.getRect(find.byKey(const ValueKey('cloud-canvas')));
  for (var y = 0.1; y < 1 && _shows('Bulutu ${target.label} yap!'); y += 0.12) {
    if (find.byIcon(Icons.arrow_forward_rounded).evaluate().isNotEmpty) break;
    await tester.dragFrom(
      box.topLeft + Offset(4, box.height * y),
      Offset(box.width - 8, 0),
    );
    await tester.pump();
  }
  await _settle(tester);
}

void main() {
  group('sesli okuma düğmesi', () {
    Future<FakeSoundBackend> open(
      WidgetTester tester, {
      required Set<String> voices,
    }) async {
      SharedPreferences.setMockInitialValues({});
      final backend = FakeSoundBackend()..voices = voices;
      await _open(tester, allStops.first, GameType.quiz,
          sound: await SoundService().init(backend: backend));
      return backend;
    }

    testWidgets('cihazda Türkçe ses varsa okur', (tester) async {
      final backend = await open(tester, voices: {'tr-TR'});
      await _tap(tester, find.byTooltip('Sesli oku'));
      expect(backend.spoken, hasLength(1));
      await _tapText(tester, 'Başla!');
      expect(find.byTooltip('Soruyu sesli oku'), findsOneWidget);
    });

    testWidgets('Türkçe ses yoksa görünmez', (tester) async {
      await open(tester, voices: {});
      expect(find.byTooltip('Sesli oku'), findsNothing);
      await _tapText(tester, 'Başla!');
      expect(find.byTooltip('Soruyu sesli oku'), findsNothing);
    });
  });

  for (final stop in _stops) {
    final level = difficultyFor(stop).name;

    testWidgets('quiz sonuna kadar oynanır ($level)', (tester) async {
      final launch = await _open(tester, stop, GameType.quiz);
      await _tapText(tester, 'Başla!');
      for (final q in stop.quiz) {
        await _tapText(tester, q.options[q.correctIndex]);
        expect(find.text(q.explanation), findsOneWidget);
        await _advance(tester);
      }
      await _finishAndCheck(tester, launch, GameType.quiz, stars: 3);
    });

    testWidgets('matematik sonuna kadar oynanır ($level)', (tester) async {
      final launch = await _open(tester, stop, GameType.skyMath);
      await _tapText(tester, 'Başla!');
      await _playChoices(
        tester,
        8,
        () => find.descendant(
          of: find.byWidgetPredicate(
            (w) => w.key is ValueKey && '${w.key}'.contains('option-'),
          ),
          matching: find.text('${_solveMath()}'),
        ),
      );
      await _finishAndCheck(tester, launch, GameType.skyMath, stars: 3);
    });

    testWidgets('hava durumu sonuna kadar oynanır ($level)', (tester) async {
      final launch = await _open(tester, stop, GameType.weather);
      await _tapText(tester, 'Başla!');
      final scenarios = [...clueScenarios, ...actionScenarios];
      await _playChoices(tester, weatherRounds, () {
        final current = scenarios.firstWhere(
          (s) => _shows(s.question) && s.clues.every((clue) => _shows(clue.$2)),
        );
        return find.text(current.options.first.$2);
      });
      await _finishAndCheck(tester, launch, GameType.weather, stars: 3);
    });

    testWidgets('bayrak avı sonuna kadar oynanır ($level)', (tester) async {
      final launch = await _open(tester, stop, GameType.flagMatch);
      await _tapText(tester, 'Başla!');
      await _playChoices(
        tester,
        difficultyFor(stop) == Difficulty.easy ? 5 : 6,
        () {
          if (_shows('Bu bayrak hangi ülkenin?')) {
            final c = countries.firstWhere((c) => _shows(c.flag));
            return find.text(c.name);
          }
          final c = countries.firstWhere((c) => _shows(c.name));
          return find.text(c.flag);
        },
      );
      await _finishAndCheck(tester, launch, GameType.flagMatch, stars: 3);
    });

    testWidgets('hafıza sonuna kadar oynanır ($level)', (tester) async {
      final launch = await _open(tester, stop, GameType.memory);
      await _tapText(tester, 'Başla!');
      final pairs = memoryPairsFor(stop);
      final emojis = [
        for (final c in [...stop.landmarks, ...stop.culture]) c.emoji,
      ];
      Finder card(int i) => find.byKey(ValueKey('card-$i'));
      String shown(int i) => emojis.firstWhere(
            (e) => find
                .descendant(of: card(i), matching: find.text(e))
                .evaluate()
                .isNotEmpty,
          );
      // Önce bütün kartlara bakıp yerlerini öğren.
      final places = <String, List<int>>{};
      for (var i = 0; i < pairs * 2; i++) {
        await tester.tap(card(i));
        await _settle(tester);
        places.putIfAbsent(shown(i), () => []).add(i);
        await tester.pump(const Duration(milliseconds: 1200));
      }
      await tester.pump(const Duration(seconds: 2));
      final firstCard = tester.getRect(card(0));
      for (final pair in places.values) {
        for (final i in pair) {
          await tester.tap(card(i), warnIfMissed: false);
          await _settle(tester);
        }
        if (!_shows('Bitir')) {
          expect(tester.getRect(card(0)), firstCard, reason: 'kartlar kaymaz');
        }
      }
      await _tapText(tester, 'Bitir');
      await _finishAndCheck(tester, launch, GameType.memory);
    });

    testWidgets('kelime ustası sonuna kadar oynanır ($level)', (tester) async {
      final launch = await _open(tester, stop, GameType.wordBuilder);
      await _tapText(tester, 'Başla!');
      for (final clue in wordsFor(stop)) {
        expect(find.text(clue.clue), findsOneWidget);
        final used = <int>{};
        for (final letter in turkishLetters(clue.word)) {
          final tile = List.generate(clue.word.length, (i) => i).firstWhere(
            (i) =>
                !used.contains(i) &&
                find
                    .descendant(
                      of: find.byKey(ValueKey('tile-$i')),
                      matching: find.text(letter),
                    )
                    .evaluate()
                    .isNotEmpty,
          );
          used.add(tile);
          await _tap(tester, find.byKey(ValueKey('tile-$tile')));
        }
        expect(find.text('Kelimeyi kurdun!'), findsOneWidget);
        await _advance(tester);
      }
      await _finishAndCheck(tester, launch, GameType.wordBuilder, stars: 3);
    });

    testWidgets('bulut boyama sonuna kadar oynanır ($level)', (tester) async {
      final launch = await _open(tester, stop, GameType.cloudPainting);
      await _tapText(tester, 'Başla!');
      for (var i = 0; i < cloudRounds; i++) {
        await _paintCloud(tester);
        expect(find.text('Harika bir bulut oldu!'), findsOneWidget);
        await _advance(tester);
      }
      await _finishAndCheck(tester, launch, GameType.cloudPainting, stars: 3);
    });
  }

  testWidgets('hep yanlış başlayan çocuk da bitirir ve 1 yıldız alır',
      (tester) async {
    final stop = allStops.first;
    final launch = await _open(tester, stop, GameType.quiz);
    await _tapText(tester, 'Başla!');
    for (final q in stop.quiz) {
      for (final (i, option) in q.options.indexed) {
        if (i != q.correctIndex) await _tapText(tester, option);
      }
      expect(find.textContaining('Neredeyse!'), findsOneWidget);
      await _tapText(tester, q.options[q.correctIndex]);
      await _advance(tester);
    }
    await _finishAndCheck(tester, launch, GameType.quiz, stars: 1);
  });

  testWidgets('matematikte yanlıştan sonra ipucu görünür', (tester) async {
    await _open(tester, allStops.first, GameType.skyMath);
    await _tapText(tester, 'Başla!');
    final answer = _solveMath();
    final wrong = List.generate(4, _option).firstWhere(
      (o) => find
          .descendant(of: o, matching: find.text('$answer'))
          .evaluate()
          .isEmpty,
    );
    await _tap(tester, wrong);
    expect(find.textContaining('topları say'), findsOneWidget);
    expect(find.text('Devam'), findsNothing);
  });

  testWidgets('bulutta yanlış karışım doğru tarifi gösterir', (tester) async {
    await _open(tester, allStops.last, GameType.cloudPainting);
    await _tapText(tester, 'Başla!');
    final canvas = find.byKey(const ValueKey('cloud-canvas'));
    await tester.tap(canvas);
    await _settle(tester);
    expect(find.text('Önce aşağıdan bir boya seç.'), findsOneWidget);
    await _tap(tester, find.byKey(const ValueKey('pot-white')));
    await tester.tap(canvas);
    await _settle(tester);
    expect(find.textContaining('Bu beyaz oldu.'), findsOneWidget);
    await _paintCloudAfterReset(tester);
    expect(find.text('Harika bir bulut oldu!'), findsOneWidget);
  });

  group('çıkış', () {
    testWidgets('anlatım ekranından çıkınca null döner', (tester) async {
      final launch = await _open(tester, allStops.first, GameType.memory);
      await tester.tap(find.byTooltip('Oyundan çık'));
      await _settle(tester);
      expect(launch.closed, isTrue);
      expect(launch.result, isNull);
    });

    testWidgets('oyun ortasında geri tuşu onay ister, sonra null döner',
        (tester) async {
      final launch = await _open(tester, allStops.first, GameType.memory);
      await _tapText(tester, 'Başla!');
      // Bekleyen kart kapatma zamanlayıcısı varken çıkmak hata vermemeli.
      await tester.tap(find.byKey(const ValueKey('card-0')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('card-1')));
      await tester.pump();

      await tester.binding.handlePopRoute();
      await _settle(tester);
      await _tapText(tester, 'Oynamaya devam');
      expect(launch.closed, isFalse);

      await tester.binding.handlePopRoute();
      await _settle(tester);
      await _tapText(tester, 'Çık');
      await tester.pump(const Duration(seconds: 2));
      expect(launch.closed, isTrue);
      expect(launch.result, isNull);
    });

    testWidgets('tekrar oynarken çıkınca önceki sonuç korunur', (tester) async {
      final stop = allStops.first;
      final launch = await _open(tester, stop, GameType.quiz);
      await _tapText(tester, 'Başla!');
      for (final q in stop.quiz) {
        await _tapText(tester, q.options[q.correctIndex]);
        await _advance(tester);
      }
      await tester.pump(const Duration(seconds: 2));
      await _tapText(tester, 'Tekrar oyna');
      expect(find.text('0/5'), findsOneWidget);
      await tester.tap(find.byTooltip('Oyundan çık'));
      await _settle(tester);
      await _tapText(tester, 'Çık');
      expect(launch.result?.stars, 3);
    });
  });

  testWidgets('dokunma hedefleri ve etiketler erişilebilir', (tester) async {
    final handle = tester.ensureSemantics();
    for (final type in GameType.values) {
      await _open(tester, _stops[1], type);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await _tapText(tester, 'Başla!');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await tester.pumpWidget(const SizedBox());
      Get.reset();
    }
    handle.dispose();
  });
}

/// Seçili boyaları bırakıp bulutu doğru renkle boyar.
Future<void> _paintCloudAfterReset(WidgetTester tester) async {
  await _tap(tester, find.byKey(const ValueKey('pot-white')));
  await _paintCloud(tester);
}
