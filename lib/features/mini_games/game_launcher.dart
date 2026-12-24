import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../core/models/explorer_stop.dart';
import 'games/cloud_painting_game.dart';
import 'games/flag_match_game.dart';
import 'games/memory_game.dart';
import 'games/quiz_game.dart';
import 'games/sky_math_game.dart';
import 'games/weather_game.dart';
import 'games/word_builder_game.dart';

/// Oyunu açar; çocuk oyunu bitirirse sonucu, yarıda çıkarsa null döndürür.
/// Sonucu kaydetmek çağıranın işidir.
Future<GameResult?> launchGame(ExplorerStop stop, GameType type) async =>
    Get.to<GameResult>(() => gameScreen(stop, type));

/// Oyunun ekranı. Kapanırken [GameResult] ya da null döndürür.
Widget gameScreen(ExplorerStop stop, GameType type) => switch (type) {
      GameType.skyMath => SkyMathGame(stop: stop),
      GameType.weather => WeatherGame(stop: stop),
      GameType.cloudPainting => CloudPaintingGame(stop: stop),
      GameType.memory => MemoryGame(stop: stop),
      GameType.quiz => QuizGame(stop: stop),
      GameType.flagMatch => FlagMatchGame(stop: stop),
      GameType.wordBuilder => WordBuilderGame(stop: stop),
    };

/// Oyunun kartlarda görünen adı.
String gameTitle(GameType type) => switch (type) {
      GameType.skyMath => 'Gökyüzü Matematik Yarışı',
      GameType.weather => 'Hava Durumu Tahmincisi',
      GameType.cloudPainting => 'Bulut Boyama',
      GameType.memory => 'Hafıza Kartları',
      GameType.quiz => 'Kaşif Bilgi Yarışı',
      GameType.flagMatch => 'Bayrak Avı',
      GameType.wordBuilder => 'Kelime Ustası',
    };
