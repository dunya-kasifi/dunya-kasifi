import '../../core/models/explorer_stop.dart';

/// Oyunu açar; çocuk oyunu bitirirse sonucu, yarıda çıkarsa null döndürür.
/// Sonucu kaydetmek çağıranın işidir.
Future<GameResult?> launchGame(ExplorerStop stop, GameType type) async => null;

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
