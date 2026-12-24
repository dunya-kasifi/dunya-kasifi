import 'package:dunya_kasifi/core/models/explorer_stop.dart';
import 'package:dunya_kasifi/core/services/progress_service.dart';
import 'package:dunya_kasifi/features/passport/badges.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ProgressService progress;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    progress = await ProgressService(stops: testStops).load();
  });

  Set<String> earned() =>
      {for (final b in badgesFor(progress).where((b) => b.earned)) b.id};

  test('başta hiç rozet yoktur; oynanamayan oyunun rozeti listelenmez', () {
    expect(earned(), isEmpty);
    final ids = badgesFor(progress).map((b) => b.id);
    expect(ids, contains('quiz'));
    expect(ids, isNot(contains('memory')));
  });

  test('oyun rozeti 3 yıldız, ilk damga bir durak ister', () async {
    await progress.recordResult('t1', result(GameType.quiz, 2));
    expect(earned(), isEmpty);
    await progress.recordResult('t1', result(GameType.quiz, 3));
    expect(earned(), {'quiz'});
    await progress.recordResult('t1', result(GameType.skyMath));
    expect(earned(), {'quiz', 'first_stamp'});
  });

  test('her şey bitince bütün rozetler kazanılabilir', () async {
    expect(explorerRank(progress), 'Çırak Kaşif');
    for (final stop in testStops) {
      for (final game in stop.games) {
        await progress.recordResult(stop.id, result(game, 3));
      }
    }
    expect(badgesFor(progress).every((b) => b.earned), isTrue);
    expect(explorerRank(progress), 'Büyük Dünya Kaşifi');
  });
}
