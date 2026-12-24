import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/models/explorer_stop.dart';
import '../../core/services/progress_service.dart';
import '../mini_games/game_launcher.dart';

/// Pasaporttaki bir rozet ve kazanma koşulu.
class ExplorerBadge {
  final String id;
  final String title;
  final String condition;
  final String? image;
  final IconData icon;
  final Color color;

  /// Şimdiye kadar yapılan ve gereken miktar.
  final int current;
  final int target;

  const ExplorerBadge({
    required this.id,
    required this.title,
    required this.condition,
    required this.icon,
    required this.color,
    required this.current,
    required this.target,
    this.image,
  });

  bool get earned => current >= target;
}

/// Rozetlerin güncel hali. Yalnızca duraklardaki içerikle gerçekten
/// kazanılabilen rozetler listelenir.
List<ExplorerBadge> badgesFor(ProgressService progress) {
  final played = {for (final stop in progress.stops) ...stop.games};
  final turkiye = progress.stopsIn(StopRegion.turkiye).length;
  final dunya = progress.stopsIn(StopRegion.dunya).length;
  final starTarget = min(30, progress.maxStars);

  int bestOf(GameType type) => progress.stops
      .fold(0, (best, stop) => max(best, progress.starsFor(stop.id, type)));

  return [
    ExplorerBadge(
      id: 'first_stamp',
      title: 'İlk Damga',
      condition: 'Bir duraktaki bütün oyunları bitir.',
      icon: Icons.approval_rounded,
      color: const Color(0xFF00796B),
      current: min(progress.totalStamps, 1),
      target: 1,
    ),
    for (final type in GameType.values)
      if (played.contains(type))
        ExplorerBadge(
          id: type.name,
          title: _gameBadgeTitle(type),
          condition: '${gameTitle(type)} oyununda 3 yıldız kazan.',
          image: switch (type) {
            GameType.skyMath => 'assets/images/badges/math_badge.jpeg',
            GameType.cloudPainting => 'assets/images/badges/art_badge.jpeg',
            GameType.weather => 'assets/images/badges/weather_badge.jpeg',
            _ => null,
          },
          icon: switch (type) {
            GameType.skyMath => Icons.calculate_rounded,
            GameType.weather => Icons.wb_sunny_rounded,
            GameType.cloudPainting => Icons.brush_rounded,
            GameType.memory => Icons.psychology_rounded,
            GameType.quiz => Icons.lightbulb_rounded,
            GameType.flagMatch => Icons.flag_rounded,
            GameType.wordBuilder => Icons.abc_rounded,
          },
          color: switch (type) {
            GameType.memory => const Color(0xFF7B1FA2),
            GameType.quiz => const Color(0xFFB84300),
            GameType.flagMatch => const Color(0xFFC2185B),
            _ => const Color(0xFF0B6BAF),
          },
          current: bestOf(type),
          target: 3,
        ),
    ExplorerBadge(
      id: 'star_hunter',
      title: 'Yıldız Avcısı',
      condition: 'Toplam $starTarget yıldız topla.',
      icon: Icons.auto_awesome_rounded,
      color: const Color(0xFF9A5B00),
      current: min(progress.totalStars, starTarget),
      target: starTarget,
    ),
    if (turkiye > 0)
      ExplorerBadge(
        id: 'turkiye',
        title: 'Türkiye Kaşifi',
        condition: 'Türkiye’deki $turkiye damganın hepsini topla.',
        icon: Icons.map_rounded,
        color: const Color(0xFFC62828),
        current: progress.stampCount(StopRegion.turkiye),
        target: turkiye,
      ),
    if (dunya > 0)
      ExplorerBadge(
        id: 'dunya',
        title: 'Dünya Kaşifi',
        condition: 'Dünyadaki $dunya damganın hepsini topla.',
        icon: Icons.public_rounded,
        color: const Color(0xFF1B7A3D),
        current: progress.stampCount(StopRegion.dunya),
        target: dunya,
      ),
  ];
}

String _gameBadgeTitle(GameType type) => switch (type) {
      GameType.skyMath => 'Matematik Pilotu',
      GameType.weather => 'Hava Uzmanı',
      GameType.cloudPainting => 'Bulut Ressamı',
      GameType.memory => 'Süper Hafıza',
      GameType.quiz => 'Bilgi Küpü',
      GameType.flagMatch => 'Bayrak Uzmanı',
      GameType.wordBuilder => 'Kelime Büyücüsü',
    };

/// Damga sayısına göre kaşifin unvanı.
String explorerRank(ProgressService progress) {
  final stamps = progress.totalStamps;
  if (stamps >= progress.stops.length) return 'Büyük Dünya Kaşifi';
  if (progress.isWorldOpen) return 'Gezgin Kaşif';
  return stamps > 0 ? 'Genç Kaşif' : 'Çırak Kaşif';
}
