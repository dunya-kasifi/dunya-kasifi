import 'dart:convert';

import 'package:dunya_kasifi/core/models/explorer_stop.dart';
import 'package:dunya_kasifi/core/services/progress_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers.dart';

Future<ProgressService> open([Map<String, Object>? saved]) {
  if (saved != null) SharedPreferences.setMockInitialValues(saved);
  return ProgressService(stops: testStops).load();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final turkiye =
      testStops.where((s) => s.region == StopRegion.turkiye).toList();
  final dunya = testStops.where((s) => s.region == StopRegion.dunya).toList();

  test('en yüksek yıldız kalır ve uygulama yeniden açılınca geri gelir',
      () async {
    final progress = await open({});
    await progress.recordResult('t1', result(GameType.quiz, 3));
    await progress.recordResult('t1', result(GameType.quiz, 1));
    await progress.travelTo(turkiye[1]);
    expect(progress.starsFor('t1', GameType.quiz), 3);

    final reopened = await open();
    expect(reopened.starsFor('t1', GameType.quiz), 3);
    expect(reopened.totalStars, 3);
    expect(reopened.currentStop.id, 't2');
  });

  test('durak, öncekinde tek yıldız kazanılınca açılır', () async {
    final progress = await open({});
    expect(progress.isUnlocked(turkiye[0]), isTrue);
    expect(progress.isUnlocked(turkiye[1]), isFalse);
    expect(progress.unlockHint(turkiye[1]), contains('Şehir t1'));

    final update = await progress.recordAndCompare('t1', result(GameType.quiz));
    expect(update.unlockedStops.map((s) => s.id), ['t2']);
    expect(update.newStamp, isFalse);
    expect(progress.isUnlocked(turkiye[1]), isTrue);
    expect(progress.isUnlocked(turkiye[2]), isFalse);
  });

  test('damga bütün oyunlar bitince bir kez verilir', () async {
    final progress = await open({});
    await progress.recordResult('t1', result(GameType.quiz));
    expect(progress.isStopCompleted(turkiye[0]), isFalse);
    final done =
        await progress.recordAndCompare('t1', result(GameType.skyMath));
    expect(done.newStamp, isTrue);
    expect(progress.stamps['t1'], isNotNull);
    final again =
        await progress.recordAndCompare('t1', result(GameType.skyMath, 3));
    expect(again.newStamp, isFalse);
    expect((await open()).stamps['t1'], isNotNull);
  });

  test('dünya beşinci Türkiye damgasıyla açılır', () async {
    final progress = await open({});
    for (final stop in turkiye.take(4)) {
      await completeStop(progress, stop);
    }
    expect(progress.isWorldOpen, isFalse);
    expect(progress.isUnlocked(dunya[0]), isFalse);
    expect(progress.unlockHint(dunya[0]), contains('1 damga'));

    await progress.recordResult('t5', result(GameType.quiz));
    final update =
        await progress.recordAndCompare('t5', result(GameType.skyMath));
    expect(update.worldOpened, isTrue);
    expect(progress.isUnlocked(dunya[0]), isTrue);
    expect(progress.isUnlocked(dunya[1]), isFalse);
  });

  group('bozuk ya da eski kayıt', () {
    for (final (name, value) in <(String, Object)>[
      ('yarım JSON', '{"stars": {"t1"'),
      ('liste', '[1, 2]'),
      ('yanlış tür', 42),
      ('yanlış alanlar', '{"stars": [], "stamps": 3, "currentStop": 7}'),
      ('boş', ''),
    ]) {
      test('$name temiz başlangıca döner', () async {
        final progress = await open({ProgressService.storageKey: value});
        expect(progress.totalStars, 0);
        expect(progress.currentStop.id, 't1');
        await progress.recordResult('t1', result(GameType.quiz, 2));
        expect((await open()).starsFor('t1', GameType.quiz), 2);
      });
    }

    test('geçerli kısımlar korunur, bilinmeyenler elenir', () async {
      final progress = await open({
        ProgressService.storageKey: jsonEncode({
          'stars': {
            't1': {'quiz': 9, 'eskiOyun': 3, 'skyMath': 'x'},
            'silinenDurak': {'quiz': 2},
            't2': 5,
          },
          'stamps': {'t3': 'tarih değil'},
          'currentStop': 'silinenDurak',
        }),
      });
      expect(progress.starsFor('t1', GameType.quiz), 3);
      expect(progress.starsFor('t1', GameType.skyMath), 0);
      expect(progress.totalStars, 3);
      expect(progress.stamps, {'t3': null});
      expect(progress.isStopCompleted(turkiye[2]), isTrue);
      expect(progress.currentStop.id, 't1');
    });

    test('kilitli durakta kalmış kayıt ilk durağa döner', () async {
      final progress = await open({
        ProgressService.storageKey: jsonEncode({'currentStop': 'd2'}),
      });
      expect(progress.currentStop.id, 't1');
    });
  });

  test('sıfırlama her şeyi siler ve kalıcıdır', () async {
    final progress = await open({});
    await completeStop(progress, turkiye[0]);
    await progress.travelTo(turkiye[1]);
    await progress.reset();
    final reopened = await open();
    expect(reopened.totalStars, 0);
    expect(reopened.totalStamps, 0);
    expect(reopened.currentStop.id, 't1');
  });
}
