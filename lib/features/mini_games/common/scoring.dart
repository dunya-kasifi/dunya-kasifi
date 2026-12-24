import '../../../core/data/stops.dart';
import '../../../core/models/explorer_stop.dart';

/// Oyunların zorluğu, durağın yolculuktaki sırasıyla yavaşça artar.
enum Difficulty { easy, medium, hard }

Difficulty difficultyFor(ExplorerStop stop) =>
    difficultyAt(allStops.indexWhere((s) => s.id == stop.id), allStops.length);

/// Listede olmayan duraklar (index < 0) kolay sayılır.
Difficulty difficultyAt(int index, int total) {
  if (index < 0 || total <= 0) return Difficulty.easy;
  final level = index * Difficulty.values.length ~/ total;
  return Difficulty.values[level.clamp(0, Difficulty.values.length - 1)];
}

/// İlk denemede bilinen soru sayısına göre yıldız. Bitiren herkes en az 1 alır.
int starsForAccuracy(int firstTry, int total) {
  if (total <= 0) return 1;
  final ratio = firstTry / total;
  if (ratio >= 0.8) return 3;
  if (ratio >= 0.5) return 2;
  return 1;
}

/// Hata ve ipucu sayısına göre yıldız.
int starsForSlips(int slips, {int forThree = 1, int forTwo = 4}) {
  if (slips <= forThree) return 3;
  if (slips <= forTwo) return 2;
  return 1;
}

/// Hafıza oyununda hamle (iki kart = bir hamle) sayısına göre yıldız.
int starsForMoves(int moves, int pairs) {
  if (moves <= (pairs * 2.25).ceil()) return 3;
  if (moves <= (pairs * 3.5).ceil()) return 2;
  return 1;
}

/// İlk denemede 10, sonraki denemelerde 5 puan.
int scoreFor({required int firstTry, required int total}) =>
    firstTry * 10 + (total - firstTry) * 5;
