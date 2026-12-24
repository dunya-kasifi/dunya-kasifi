import 'dart:math';

import '../common/turkish_text.dart';

/// Karışık harf taşlarından tek bir kelime kurma mantığı.
class WordPuzzle {
  final List<String> letters;
  final List<String> tiles;

  /// Her kutudaki taşın [tiles] içindeki sırası; boşsa null.
  final List<int?> slots;

  /// Yanlış denemeler ve alınan ipuçları.
  int slips = 0;

  WordPuzzle(String word, {Random? random})
      : this._(turkishLetters(word), random ?? Random());

  WordPuzzle._(this.letters, Random random)
      : tiles = _shuffled(letters, random),
        slots = List.filled(letters.length, null);

  /// Kelimenin kendisi çıkmayacak şekilde karıştırır.
  static List<String> _shuffled(List<String> letters, Random random) {
    final tiles = [...letters];
    if (letters.toSet().length < 2) return tiles;
    do {
      tiles.shuffle(random);
    } while (tiles.join() == letters.join());
    return tiles;
  }

  bool isUsed(int tile) => slots.contains(tile);
  bool get isFull => !slots.contains(null);
  bool isRight(int slot) =>
      slots[slot] != null && tiles[slots[slot]!] == letters[slot];
  bool get isSolved => List.generate(letters.length, (i) => i).every(isRight);

  /// Taşı ilk boş kutuya koyar.
  void place(int tile) {
    final slot = slots.indexOf(null);
    if (slot == -1 || isUsed(tile)) return;
    slots[slot] = tile;
  }

  void clear(int slot) => slots[slot] = null;

  /// Kutular doluysa denetler: yanlış harfler geri döner, doğrular kalır.
  /// Kelime çözüldüyse true.
  bool check() {
    if (isSolved) return true;
    if (!isFull) return false;
    slips++;
    for (var i = 0; i < slots.length; i++) {
      if (!isRight(i)) slots[i] = null;
    }
    return false;
  }

  /// Doğru olmayan ilk kutuya doğru harfi yerleştirir.
  void hint() {
    final slot =
        List.generate(letters.length, (i) => i).indexWhere((i) => !isRight(i));
    if (slot == -1) return;
    slips++;
    final settled = {
      for (var i = 0; i < slots.length; i++)
        if (isRight(i)) slots[i],
    };
    final tile = List.generate(tiles.length, (i) => i).firstWhere(
      (t) => tiles[t] == letters[slot] && !settled.contains(t),
    );
    final previous = slots.indexOf(tile);
    if (previous != -1) slots[previous] = null;
    slots[slot] = tile;
  }
}
