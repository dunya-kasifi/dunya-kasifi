import 'package:get/get.dart';

import '../models/explorer_stop.dart';

/// Çocuğun ilerlemesi. Yalnızca cihazda saklanır.
class ProgressService extends GetxService {
  static ProgressService get to => Get.find();

  /// durak id -> oyun -> kazanılan en yüksek yıldız
  final RxMap<String, Map<GameType, int>> stars =
      <String, Map<GameType, int>>{}.obs;

  Future<void> recordResult(String stopId, GameResult result) async {
    final current = Map<GameType, int>.of(stars[stopId] ?? const {});
    final best = current[result.type] ?? 0;
    if (result.stars > best) current[result.type] = result.stars;
    stars[stopId] = current;
  }

  int starsFor(String stopId, GameType type) => stars[stopId]?[type] ?? 0;

  /// Duraktaki tüm oyunlar en az bir yıldızla bittiyse pasaport damgası verilir.
  bool isStopCompleted(ExplorerStop stop) =>
      stop.games.every((g) => starsFor(stop.id, g) > 0);
}
