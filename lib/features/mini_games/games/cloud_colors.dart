import 'dart:math';
import 'dart:ui';

import '../common/scoring.dart';

/// Çocuğun seçebildiği boya kapları.
enum PaintPot {
  red('Kırmızı', Color(0xFFF44336)),
  yellow('Sarı', Color(0xFFFFD600)),
  blue('Mavi', Color(0xFF2979FF)),
  white('Beyaz', Color(0xFFFFFFFF));

  final String label;
  final Color color;
  const PaintPot(this.label, this.color);
}

/// Boyalardan elde edilen renkler ve tarifleri.
enum CloudColor {
  red('kırmızı', Color(0xFFF44336), {PaintPot.red}),
  yellow('sarı', Color(0xFFFFD600), {PaintPot.yellow}),
  blue('mavi', Color(0xFF2979FF), {PaintPot.blue}),
  white('beyaz', Color(0xFFFFFFFF), {PaintPot.white}),
  orange('turuncu', Color(0xFFFF9100), {PaintPot.red, PaintPot.yellow}),
  green('yeşil', Color(0xFF43A047), {PaintPot.blue, PaintPot.yellow}),
  purple('mor', Color(0xFF8E24AA), {PaintPot.red, PaintPot.blue}),
  pink('pembe', Color(0xFFF48FB1), {PaintPot.red, PaintPot.white}),
  lightBlue('açık mavi', Color(0xFF90CAF9), {PaintPot.blue, PaintPot.white}),
  lightYellow('açık sarı', Color(0xFFFFF59D), {
    PaintPot.yellow,
    PaintPot.white,
  });

  final String label;
  final Color color;
  final Set<PaintPot> recipe;
  const CloudColor(this.label, this.color, this.recipe);

  bool get isMix => recipe.length > 1;

  String get recipeText => recipe.map((p) => p.label).join(' + ');
}

/// Bir ya da iki boyanın karışımı; boya seçilmediyse null.
CloudColor? mixPaints(Set<PaintPot> pots) {
  for (final color in CloudColor.values) {
    if (color.recipe.length == pots.length && color.recipe.containsAll(pots)) {
      return color;
    }
  }
  return null;
}

const int cloudRounds = 4;

/// Boyanacak bulutların renkleri: kolayda iki ana renk ve iki karışım,
/// zorda dört karışım.
List<CloudColor> buildCloudTargets(Difficulty difficulty, {Random? random}) {
  final rng = random ?? Random();
  final primaries = [CloudColor.red, CloudColor.yellow, CloudColor.blue]
    ..shuffle(rng);
  final mixes = [CloudColor.orange, CloudColor.green, CloudColor.purple]
    ..shuffle(rng);
  final tints = [
    CloudColor.pink,
    CloudColor.lightBlue,
    CloudColor.lightYellow,
  ]..shuffle(rng);
  return switch (difficulty) {
    Difficulty.easy => [...primaries.take(2), ...mixes.take(2)],
    Difficulty.medium => [primaries.first, ...mixes],
    Difficulty.hard => [...mixes.take(2), ...tints.take(2)],
  };
}
