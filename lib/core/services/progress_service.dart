import 'dart:math';

import 'package:get/get.dart';

import '../data/stops.dart';
import '../models/explorer_stop.dart';
import 'local_store.dart';

/// Bir oyun sonucu kaydedilince nelerin değiştiği (kutlama ekranı için).
class ProgressUpdate {
  final bool newStamp;
  final bool worldOpened;
  final List<ExplorerStop> unlockedStops;

  const ProgressUpdate({
    this.newStamp = false,
    this.worldOpened = false,
    this.unlockedStops = const [],
  });

  bool get hasNews => newStamp || worldOpened || unlockedStops.isNotEmpty;
}

/// Çocuğun ilerlemesi. Yalnızca cihazda saklanır.
class ProgressService extends GetxService {
  static ProgressService get to => Get.find();

  static const storageKey = 'progress_v1';

  /// Dünya haritasını açan Türkiye damgası sayısı.
  static const _stampsForWorld = 5;

  final List<ExplorerStop> stops;
  final LocalStore _store;

  ProgressService({List<ExplorerStop>? stops, LocalStore? store})
      : stops = stops ?? allStops,
        _store = store ?? const LocalStore();

  /// durak id -> oyun -> kazanılan en yüksek yıldız
  final RxMap<String, Map<GameType, int>> stars =
      <String, Map<GameType, int>>{}.obs;

  /// durak id -> damganın kazanıldığı gün (eski kayıtlarda bilinmeyebilir)
  final RxMap<String, DateTime?> stamps = <String, DateTime?>{}.obs;

  final RxnString _currentStopId = RxnString();

  Future<ProgressService> load() async {
    final data = await _store.readMap(storageKey);
    stars.assignAll(_parseStars(data['stars']));
    stamps.assignAll(_parseStamps(data['stamps']));
    // Oyunların hepsi bitmiş ama damgası kaydedilmemiş duraklar.
    for (final stop in stops) {
      if (isStopCompleted(stop)) stamps.putIfAbsent(stop.id, () => null);
    }
    final current = data['currentStop'];
    _currentStopId.value = current is String ? current : null;
    return this;
  }

  static Map<String, Map<GameType, int>> _parseStars(Object? raw) {
    final result = <String, Map<GameType, int>>{};
    if (raw is! Map) return result;
    final types = GameType.values.asNameMap();
    raw.forEach((stopId, games) {
      if (stopId is! String || games is! Map) return;
      final parsed = <GameType, int>{};
      games.forEach((name, value) {
        final type = types[name];
        if (type == null || value is! int || value < 1) return;
        parsed[type] = min(value, 3);
      });
      if (parsed.isNotEmpty) result[stopId] = parsed;
    });
    return result;
  }

  static Map<String, DateTime?> _parseStamps(Object? raw) {
    final result = <String, DateTime?>{};
    if (raw is! Map) return result;
    raw.forEach((stopId, date) {
      if (stopId is! String) return;
      result[stopId] = date is String ? DateTime.tryParse(date) : null;
    });
    return result;
  }

  Future<void> _save() => _store.writeMap(storageKey, {
        'stars': {
          for (final entry in stars.entries)
            entry.key: {
              for (final game in entry.value.entries) game.key.name: game.value,
            },
        },
        'stamps': {
          for (final entry in stamps.entries)
            entry.key: entry.value?.toIso8601String(),
        },
        'currentStop': _currentStopId.value,
      });

  Future<void> recordResult(String stopId, GameResult result) =>
      recordAndCompare(stopId, result);

  /// Sonucu kaydeder; yeni damga ve yeni açılan durakları bildirir.
  Future<ProgressUpdate> recordAndCompare(
      String stopId, GameResult result) async {
    final openBefore = {
      for (final stop in stops)
        if (isUnlocked(stop)) stop.id,
    };
    final worldBefore = isWorldOpen;

    final current = Map<GameType, int>.of(stars[stopId] ?? const {});
    final best = current[result.type] ?? 0;
    if (result.stars > best) current[result.type] = result.stars;
    stars[stopId] = current;

    final stop = stops.firstWhereOrNull((s) => s.id == stopId);
    final newStamp =
        stop != null && !stamps.containsKey(stopId) && isStopCompleted(stop);
    if (newStamp) stamps[stopId] = DateTime.now();

    await _save();
    return ProgressUpdate(
      newStamp: newStamp,
      worldOpened: !worldBefore && isWorldOpen,
      unlockedStops: [
        for (final stop in stops)
          if (isUnlocked(stop) && !openBefore.contains(stop.id)) stop,
      ],
    );
  }

  int starsFor(String stopId, GameType type) => stars[stopId]?[type] ?? 0;

  /// Duraktaki tüm oyunlar en az bir yıldızla bittiyse pasaport damgası verilir.
  /// Bir kez kazanılan damga geri alınmaz.
  bool isStopCompleted(ExplorerStop stop) =>
      stamps.containsKey(stop.id) ||
      stop.games.every((g) => starsFor(stop.id, g) > 0);

  List<ExplorerStop> stopsIn(StopRegion region) =>
      stops.where((s) => s.region == region).toList();

  int starsAt(ExplorerStop stop) =>
      stop.games.fold(0, (sum, game) => sum + starsFor(stop.id, game));

  int get totalStars => stops.fold(0, (sum, stop) => sum + starsAt(stop));

  int get maxStars => stops.fold(0, (sum, stop) => sum + stop.games.length * 3);

  int stampCount(StopRegion region) =>
      stopsIn(region).where(isStopCompleted).length;

  int get totalStamps => stops.where(isStopCompleted).length;

  int get stampsNeededForWorld =>
      min(_stampsForWorld, stopsIn(StopRegion.turkiye).length);

  bool get isWorldOpen =>
      stampCount(StopRegion.turkiye) >= stampsNeededForWorld;

  /// Aynı bölgede [stop]'tan hemen önceki durak; ilk durakta null.
  ExplorerStop? previousOf(ExplorerStop stop) {
    final siblings = stopsIn(stop.region);
    final index = siblings.indexWhere((s) => s.id == stop.id);
    return index > 0 ? siblings[index - 1] : null;
  }

  bool isUnlocked(ExplorerStop stop) {
    if (starsAt(stop) > 0 || stamps.containsKey(stop.id)) return true;
    if (stop.region == StopRegion.dunya && !isWorldOpen) return false;
    final previous = previousOf(stop);
    return previous == null ||
        starsAt(previous) > 0 ||
        stamps.containsKey(previous.id);
  }

  /// Kilitli durağın nasıl açılacağını çocuğa anlatır.
  String unlockHint(ExplorerStop stop) {
    if (stop.region == StopRegion.dunya && !isWorldOpen) return worldHint;
    final previous = previousOf(stop);
    return previous == null
        ? '${stop.city} seni bekliyor!'
        : '${stop.city} henüz kilitli. Açmak için ${previous.city} durağında '
            'bir oyun bitir ve en az 1 yıldız kazan!';
  }

  String get worldHint {
    final missing = stampsNeededForWorld - stampCount(StopRegion.turkiye);
    return 'Dünya turu için Türkiye’den $missing damga daha topla! Bir '
        'duraktaki bütün oyunları bitirince damga kazanırsın.';
  }

  /// Çocuğun en son bulunduğu durak; kayıt yoksa ilk durak.
  ExplorerStop get currentStop {
    final saved = stops.firstWhereOrNull((s) => s.id == _currentStopId.value);
    return saved != null && isUnlocked(saved) ? saved : stops.first;
  }

  /// Sıradaki görev: açık olup henüz damgası olmayan ilk durak.
  ExplorerStop? get nextStop =>
      stops.firstWhereOrNull((s) => isUnlocked(s) && !isStopCompleted(s));

  Future<void> travelTo(ExplorerStop stop) async {
    _currentStopId.value = stop.id;
    await _save();
  }

  Future<void> reset() async {
    stars.clear();
    stamps.clear();
    _currentStopId.value = null;
    await _save();
  }
}
