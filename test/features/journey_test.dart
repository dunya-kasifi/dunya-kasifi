import 'package:dunya_kasifi/core/models/explorer_stop.dart';
import 'package:dunya_kasifi/core/services/profile_service.dart';
import 'package:dunya_kasifi/core/services/progress_service.dart';
import 'package:dunya_kasifi/features/map/map_screen.dart';
import 'package:dunya_kasifi/features/map/world_map.dart';
import 'package:dunya_kasifi/features/passport/certificate_screen.dart';
import 'package:dunya_kasifi/features/passport/passport_screen.dart';
import 'package:dunya_kasifi/features/stop/stop_detail_screen.dart';
import 'package:dunya_kasifi/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';
import 'test_app.dart';

void main() {
  late WorldMap realMap;

  setUpAll(() async {
    await loadFonts();
    realMap = loadRealMap();
  });

  final next = find.byKey(const ValueKey('onboarding-next'));

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pump();
    await tester.tap(finder);
    await settle(tester);
    expect(tester.takeException(), isNull);
  }

  for (final (name, size, scale) in [
    ('küçük telefon', const Size(360, 640), 1.3),
    ('yatay telefon', const Size(640, 360), 1.3),
    ('tablet', const Size(1024, 1366), 1.0),
    ('yatay tablet', const Size(1366, 1024), 1.3),
  ]) {
    testWidgets('$name: tanışma -> harita -> durak -> pasaport',
        (tester) async {
      await setUpServices(map: realMap);
      setScreen(tester, size, textScale: scale);
      await tester.pumpWidget(const DunyaKasifiApp());
      await settle(tester);
      expect(find.text('Merhaba Kaşif!'), findsOneWidget);

      await tap(tester, next);
      await tap(tester, find.byKey(const ValueKey('avatar-2')));
      await tester.enterText(find.byType(TextField), 'Mavi Kartal');
      await tap(tester, next);
      expect(find.text('Neyle uçmak istersin?'), findsOneWidget);
      await tap(tester, find.byKey(const ValueKey('vehicle-3')));

      // Düğmeyle ve cihazın geri tuşuyla dönülebilir.
      await tap(tester, find.byTooltip('Geri'));
      expect(find.text('Kaşifini seç'), findsOneWidget);
      expect(find.text('Mavi Kartal'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await settle(tester);
      expect(find.text('Merhaba Kaşif!'), findsOneWidget);

      for (var i = 0; i < 3; i++) {
        await tap(tester, next);
      }
      await tap(tester, find.byKey(const ValueKey('equipment-compass')));
      await tap(tester, next);
      final pad = find.text('✍️ Parmağınla imzala');
      await tester.ensureVisible(pad);
      await tester.pump();
      await tester.drag(pad, const Offset(40, 20), warnIfMissed: false);
      await settle(tester);
      expect(ProfileService.to.signature, isNotEmpty);
      await tap(tester, next);
      await tap(tester, button('Maceraya başla'));

      expect(find.byType(MapScreen), findsOneWidget);
      expect(ProfileService.to.onboardingDone.value, isTrue);
      expect(find.text('Mavi Kartal'), findsOneWidget);

      await tap(tester, find.byKey(const ValueKey('card-t2')));
      expect(find.textContaining('henüz kilitli'), findsOneWidget);
      await tap(tester, button('Anladım!'));

      await tap(tester, find.byKey(const ValueKey('card-t1')));
      expect(find.byType(StopDetailScreen), findsOneWidget);
      await tester.drag(
          find.byType(SingleChildScrollView).last, const Offset(0, -2000));
      await settle(tester);
      expect(tester.takeException(), isNull);
      await tap(tester, find.byTooltip('Geri'));

      await tap(tester, find.text('Dünya'));
      expect(find.textContaining('5 damga daha topla'), findsOneWidget);

      await completeStop(ProgressService.to, testStops.first);
      await tap(tester, find.byTooltip('Pasaportum'));
      expect(find.byType(PassportScreen), findsOneWidget);
      for (final tab in ['Dünya', 'Rozetler', 'Türkiye']) {
        await tap(tester, find.widgetWithText(Tab, tab));
      }
      await tap(tester, find.byTooltip('Başarı sertifikam'));
      expect(find.byType(CertificateScreen), findsOneWidget);
      expect(find.text('Mavi Kartal'), findsOneWidget);
    });
  }

  testWidgets('oyun sonucu damga ve yeni durak kazandırır', (tester) async {
    await setUpServices();
    setScreen(tester, const Size(360, 640), textScale: 1.3);
    ExplorerStop? chosen;
    GameResult? outcome;
    await tester.pumpWidget(TestApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async => chosen = await Navigator.of(context).push(
            MaterialPageRoute<ExplorerStop>(
              builder: (_) => StopDetailScreen(
                stop: testStops.first,
                launcher: (_, __) async => outcome,
              ),
            ),
          ),
          child: const Text('aç'),
        ),
      ),
    ));
    await tap(tester, find.text('aç'));

    // Yarıda bırakılan oyun kaydedilmez.
    await tap(tester, find.byKey(const ValueKey('game-quiz')));
    expect(ProgressService.to.totalStars, 0);

    outcome = result(GameType.quiz, 2);
    await tap(tester, find.byKey(const ValueKey('game-quiz')));
    expect(find.text('Yeni durak açıldı: Şehir t2'), findsOneWidget);
    await tap(tester, find.text('Burada kal'));

    outcome = result(GameType.skyMath, 3);
    await tap(tester, find.byKey(const ValueKey('game-skyMath')));
    expect(find.text('Damga kazandın!'), findsOneWidget);
    await tap(tester, find.text('Burada kal'));
    expect(ProgressService.to.totalStamps, 1);
    expect(chosen, isNull);
  });

  testWidgets('kaldığı yerden devam eder ve haritadaki durak açılır',
      (tester) async {
    await setUpServices(map: realMap);
    setScreen(tester, const Size(360, 640), textScale: 1.3);
    await ProfileService.to.completeOnboarding();
    await ProgressService.to.recordResult('t1', result(GameType.quiz));
    await ProgressService.to.travelTo(testStops[1]);
    await tester.pumpWidget(const DunyaKasifiApp());
    await settle(tester);
    expect(find.byType(MapScreen), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('pin-t2')));
    await settle(tester);
    expect(find.byType(StopDetailScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('araç yeni durağa uçar ve oraya yerleşir', (tester) async {
    await setUpServices(map: realMap);
    setScreen(tester, const Size(360, 640), textScale: 1.3);
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures();
    await ProgressService.to.recordResult('t1', result(GameType.quiz));
    await tester.pumpWidget(const TestApp(home: MapScreen()));
    await settle(tester);
    final card = find.byKey(const ValueKey('card-t2'));
    await tester.ensureVisible(card);
    await tester.pump();
    await tester.tap(card);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(StopDetailScreen), findsNothing);
    await settle(tester);
    await settle(tester);
    expect(find.byType(StopDetailScreen), findsOneWidget);
    expect(ProgressService.to.currentStop.id, 't2');
    expect(tester.takeException(), isNull);
  });

  testWidgets('ekran okuyucu ve dokunma alanı kuralları', (tester) async {
    final handle = tester.ensureSemantics();
    await setUpServices(map: realMap);
    setScreen(tester, const Size(360, 640));
    await tester.pumpWidget(const TestApp(home: PassportScreen()));
    await settle(tester);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await tester
        .pumpWidget(TestApp(home: StopDetailScreen(stop: testStops.first)));
    await settle(tester);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });
}
