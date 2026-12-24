import 'dart:math';

import 'package:dunya_kasifi/core/models/explorer_stop.dart';
import 'package:dunya_kasifi/core/services/progress_service.dart';
import 'package:dunya_kasifi/core/services/sound_service.dart';
import 'package:dunya_kasifi/features/settings/parental_gate.dart';
import 'package:dunya_kasifi/features/settings/parents_screen.dart';
import 'package:dunya_kasifi/features/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';
import 'test_app.dart';

/// Ekrandaki "12 × 7 = ?" sorusunun cevabı.
int solve(WidgetTester tester) {
  final text = tester.widget<Text>(find.textContaining('× ')).data!;
  final numbers =
      RegExp(r'\d+').allMatches(text).map((m) => int.parse(m[0]!)).toList();
  return numbers[0] * numbers[1];
}

Future<void> answer(WidgetTester tester, String value) async {
  await tester.enterText(find.byKey(const ValueKey('parental-answer')), value);
  await tester.tap(button('Devam'));
  await settle(tester);
}

Future<void> tapTile(WidgetTester tester, String title) async {
  await tester.ensureVisible(find.text(title));
  await settle(tester);
  await tester.tap(find.text(title));
  await settle(tester);
}

void main() {
  setUpAll(loadFonts);

  test('ebeveyn sorusu tek haneli ezberin dışındadır', () {
    for (var seed = 0; seed < 200; seed++) {
      final q = ParentalQuestion.random(Random(seed));
      expect(q.a, inInclusiveRange(12, 19));
      expect(q.b, inInclusiveRange(6, 9));
      expect(q.accepts(' ${q.a * q.b} '), isTrue);
      expect(q.accepts('${q.a * q.b + 1}'), isFalse);
      expect(q.accepts(''), isFalse);
      expect(q.accepts('abc'), isFalse);
    }
  });

  testWidgets('üç yanlış cevap kapıyı kapatır, doğru cevap açar',
      (tester) async {
    await setUpServices();
    setScreen(tester, const Size(360, 640), textScale: 1.3);
    await tester.pumpWidget(const TestApp(home: SettingsScreen()));
    await settle(tester);

    await tapTile(tester, 'Ebeveynler için');
    for (var i = 0; i < 3; i++) {
      await answer(tester, '1');
    }
    expect(find.byKey(const ValueKey('parental-answer')), findsNothing);
    expect(find.byType(ParentsScreen), findsNothing);

    await tapTile(tester, 'Ebeveynler için');
    await answer(tester, '${solve(tester)}');
    expect(find.byType(ParentsScreen), findsOneWidget);
    expect(find.textContaining('hiçbir kişisel veri toplamaz'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sıfırlama ebeveyn kapısı ve onay ister', (tester) async {
    await setUpServices();
    setScreen(tester, const Size(360, 640), textScale: 1.3);
    await ProgressService.to.recordResult('t1', result(GameType.quiz));
    await tester.pumpWidget(const TestApp(home: SettingsScreen()));
    await settle(tester);

    await tapTile(tester, 'İlerlemeyi sıfırla');
    await answer(tester, '${solve(tester)}');
    await tester.tap(find.text('Vazgeç'));
    await settle(tester);
    expect(ProgressService.to.totalStars, 1);

    await tapTile(tester, 'İlerlemeyi sıfırla');
    await answer(tester, '${solve(tester)}');
    await tester.tap(button('Evet, sil'));
    await settle(tester);
    expect(ProgressService.to.totalStars, 0);
  });

  testWidgets('ses anahtarı sesli okumayı da kapatır', (tester) async {
    await setUpServices();
    setScreen(tester, const Size(360, 640), textScale: 1.3);
    await tester.pumpWidget(const TestApp(home: SettingsScreen()));
    await settle(tester);
    await tester.tap(find.byType(Switch).first);
    await settle(tester);
    expect(SoundService.to.enabled.value, isFalse);
    expect(tester.widget<Switch>(find.byType(Switch).last).onChanged, isNull);
  });
}
