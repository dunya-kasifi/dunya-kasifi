import 'dart:io';

import 'package:dunya_kasifi/core/models/explorer_stop.dart';
import 'package:dunya_kasifi/core/services/profile_service.dart';
import 'package:dunya_kasifi/core/services/progress_service.dart';
import 'package:dunya_kasifi/core/services/sound_service.dart';
import 'package:dunya_kasifi/features/map/world_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Testlerin gerçek içerikten bağımsız kalması için kısa duraklar.
ExplorerStop testStop(
  String id,
  StopRegion region,
  LatLng location, {
  List<GameType> games = const [GameType.skyMath, GameType.quiz],
}) =>
    ExplorerStop(
      id: id,
      city: 'Şehir $id',
      country: 'Türkiye',
      flagEmoji: '🇹🇷',
      region: region,
      location: location,
      tagline: '$id şehrinde seni bekleyen uzun ve neşeli bir macera var!',
      imagePath: 'assets/images/cities/$id.jpeg',
      games: games,
      landmarks: const [
        CultureCard(
          emoji: '🗼',
          title: 'Oldukça Uzun Adlı Tarihi Kule',
          description: 'Şehri tepeden gören, çok eski bir taş kule.',
        ),
      ],
      culture: const [
        CultureCard(
          emoji: '🥯',
          title: 'Simit',
          description: 'Susamlı, çıtır halka ekmek.',
        ),
      ],
      funFacts: const ['Bu şehir iki kıtada birden yer alır.'],
      phrases: const [Phrase(text: 'Günaydın', meaning: 'Sabah selamı')],
      quiz: const [],
    );

final testStops = <ExplorerStop>[
  for (var i = 1; i <= 6; i++)
    testStop('t$i', StopRegion.turkiye, LatLng(37 + i * 0.6, 26 + i * 2.5)),
  testStop('d1', StopRegion.dunya, const LatLng(37.9, 23.7)),
  testStop('d2', StopRegion.dunya, const LatLng(-33.8, 151.2)),
];

GameResult result(GameType type, [int stars = 1]) =>
    GameResult(type: type, stars: stars, score: 10);

Future<void> completeStop(ProgressService progress, ExplorerStop stop) async {
  for (final game in stop.games) {
    await progress.recordResult(stop.id, result(game));
  }
}

class FakeSoundBackend implements SoundBackend {
  final played = <String>[];
  final spoken = <String>[];
  Set<String> voices = {'tr-TR'};
  bool broken = false;
  int stops = 0;

  @override
  Future<void> prepare() async {}

  @override
  Future<void> playAsset(String asset) async {
    if (broken) throw PlatformException(code: 'audio');
    played.add(asset);
  }

  @override
  Future<void> stopAll() async => stops++;

  @override
  Future<bool> hasOfflineVoice(String languageCode) async =>
      voices.contains(languageCode);

  @override
  Future<void> speak(String text, String languageCode) async =>
      spoken.add(text);

  @override
  Future<void> stopSpeaking() async {}
}

WorldMap loadRealMap() =>
    parseWorldMap(File('assets/data/world_map.json').readAsStringSync());

/// Bütün servisleri temiz kayıtla kurar.
Future<FakeSoundBackend> setUpServices({
  Map<String, Object> saved = const {},
  WorldMap? map,
}) async {
  Get.reset();
  SharedPreferences.setMockInitialValues(saved);
  final backend = FakeSoundBackend();
  await Get.put(ProfileService()).load();
  await Get.put(ProgressService(stops: testStops)).load();
  await Get.put(SoundService()).init(backend: backend);
  Get.put(WorldMapService(
      preloaded: map ?? const WorldMap(dunya: [], turkiye: [])));
  return backend;
}

/// Gerçek yazı tipiyle ölçülsün ki taşmalar testte de görünsün.
Future<void> loadFonts() async {
  final loader = FontLoader('Quicksand');
  for (final weight in ['Regular', 'Medium', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/Quicksand-$weight.ttf'));
  }
  await loader.load();
}

void setScreen(WidgetTester tester, Size size, {double textScale = 1}) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  tester.platformDispatcher
    ..textScaleFactorTestValue = textScale
    ..accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher
      ..clearTextScaleFactorTestValue()
      ..clearAccessibilityFeaturesTestValue();
  });
}

/// Sonsuz animasyonlara takılmadan birkaç kare ilerletir.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Finder button(String text) => find.widgetWithText(FilledButton, text);
