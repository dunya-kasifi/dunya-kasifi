import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

/// Haritadaki tek bir kara parçası.
class LandShape {
  final String countryId;
  final List<LatLng> points;

  const LandShape(this.countryId, this.points);
}

/// Çizime hazır kara parçaları. Uzaktan bakılan dünya görünümü daha az, yakın
/// Türkiye görünümü daha çok ayrıntı içerir; ikisi de kaydırırken akıcı kalır.
class WorldMap {
  final List<LandShape> dunya;
  final List<LandShape> turkiye;

  const WorldMap({required this.dunya, required this.turkiye});
}

const turkiyeCountryId = '792';

/// `assets/data/world_map.json` metnini çizime hazırlar. Bozuk parçalar
/// atlanır; dosya bir liste değilse [FormatException] fırlatır.
WorldMap parseWorldMap(String source) {
  final json = jsonDecode(source);
  if (json is! List) throw const FormatException('Harita listesi bekleniyordu');
  final dunya = <LandShape>[];
  final turkiye = <LandShape>[];
  for (final country in json) {
    if (country is! Map || country['rings'] is! List) continue;
    final id = '${country['id']}';
    for (final ring in country['rings'] as List) {
      final whole = _readRing(ring);
      if (whole == null) continue;
      for (final points in _splitAtDateLine(whole)) {
        final box = _Box.of(points);
        if (id == turkiyeCountryId || box.width * box.height > 0.04) {
          dunya.add(LandShape(id, _toLatLng(_simplify(points, 0.05))));
        }
        if (box.touchesTurkiyeView) {
          // Türkiye'nin sınırları tam ayrıntısıyla kalır.
          final tolerance = id == turkiyeCountryId ? 0.0 : 0.012;
          turkiye.add(LandShape(id, _toLatLng(_simplify(points, tolerance))));
        }
      }
    }
  }
  return WorldMap(dunya: dunya, turkiye: turkiye);
}

typedef _P = Point<double>;

List<_P>? _readRing(Object? ring) {
  if (ring is! List || ring.length < 6) return null;
  final points = <_P>[];
  for (var i = 0; i + 1 < ring.length; i += 2) {
    final lng = ring[i], lat = ring[i + 1];
    if (lng is! num || lat is! num) return null;
    if (lng.abs() > 180 || lat.abs() > 90) return null;
    points.add(_P(lng.toDouble(), lat.toDouble()));
  }
  return points;
}

/// 180. meridyeni aşan ülkeler (ör. Rusya) haritanın bir ucundan öbürüne çizgi
/// çekmesin diye iki yakaya bölünür.
List<List<_P>> _splitAtDateLine(List<_P> ring) {
  var shift = 0.0;
  var crosses = false;
  final unwrapped = [ring.first];
  for (var i = 1; i < ring.length; i++) {
    final step = ring[i].x - ring[i - 1].x;
    if (step.abs() > 180) {
      shift += step > 0 ? -360 : 360;
      crosses = true;
    }
    unwrapped.add(_P(ring[i].x + shift, ring[i].y));
  }
  if (!crosses) return [ring];
  return [
    for (final offset in [-360.0, 0.0, 360.0])
      _clip(
        _clip([for (final p in unwrapped) _P(p.x + offset, p.y)], -180, 1),
        180,
        -1,
      ),
  ].where((part) => part.length >= 3).toList();
}

/// Halkanın dikey [edge] çizgisinin [side] yönünde (1 doğu, -1 batı) kalan
/// kısmı (Sutherland–Hodgman).
List<_P> _clip(List<_P> ring, double edge, int side) {
  bool inside(_P p) => (p.x - edge) * side >= 0;
  final result = <_P>[];
  for (var i = 0; i < ring.length; i++) {
    final a = ring[i], b = ring[(i + 1) % ring.length];
    if (inside(a)) result.add(a);
    if (inside(a) != inside(b)) {
      final t = (edge - a.x) / (b.x - a.x);
      result.add(_P(edge, a.y + (b.y - a.y) * t));
    }
  }
  return result;
}

List<LatLng> _toLatLng(List<_P> points) =>
    [for (final p in points) LatLng(p.y, p.x)];

class _Box {
  final double west, east, south, north;

  const _Box(this.west, this.east, this.south, this.north);

  factory _Box.of(List<_P> points) {
    var west = 180.0, east = -180.0, south = 90.0, north = -90.0;
    for (final p in points) {
      west = min(west, p.x);
      east = max(east, p.x);
      south = min(south, p.y);
      north = max(north, p.y);
    }
    return _Box(west, east, south, north);
  }

  double get width => east - west;
  double get height => north - south;

  /// Türkiye görünümünde en uzaktayken bile ekrana girebilecek bölge.
  bool get touchesTurkiyeView =>
      east > 0 && west < 75 && north > 8 && south < 66;
}

/// Douglas–Peucker sadeleştirmesi; [tolerance] derece cinsindendir.
List<_P> _simplify(List<_P> points, double tolerance) {
  if (tolerance <= 0 || points.length <= 8) return points;
  final keep = List.filled(points.length, false);
  // Kapalı halkada ilk ve son nokta aynı olabildiğinden ortadan bölünür.
  final middle = points.length ~/ 2;
  keep[0] = keep[middle] = keep[points.length - 1] = true;
  final stack = [(0, middle), (middle, points.length - 1)];
  final limit = tolerance * tolerance;
  while (stack.isNotEmpty) {
    final (first, last) = stack.removeLast();
    var farthest = -1;
    var distance = limit;
    for (var i = first + 1; i < last; i++) {
      final d = _segmentDistance2(points[i], points[first], points[last]);
      if (d > distance) {
        distance = d;
        farthest = i;
      }
    }
    if (farthest < 0) continue;
    keep[farthest] = true;
    stack
      ..add((first, farthest))
      ..add((farthest, last));
  }
  final result = [
    for (var i = 0; i < points.length; i++)
      if (keep[i]) points[i],
  ];
  return result.length < 4 ? points : result;
}

double _segmentDistance2(_P p, _P a, _P b) {
  final dx = b.x - a.x, dy = b.y - a.y;
  final length2 = dx * dx + dy * dy;
  final t = length2 == 0
      ? 0.0
      : (((p.x - a.x) * dx + (p.y - a.y) * dy) / length2).clamp(0.0, 1.0);
  final ex = p.x - (a.x + t * dx), ey = p.y - (a.y + t * dy);
  return ex * ex + ey * ey;
}

/// Haritayı arka planda bir kez hazırlar ve bellekte tutar.
class WorldMapService extends GetxService {
  static WorldMapService get to => Get.find();

  final Rxn<WorldMap> map;

  WorldMapService({WorldMap? preloaded}) : map = Rxn(preloaded);

  Future<void> load() async {
    if (map.value != null) return;
    try {
      final source = await rootBundle.loadString('assets/data/world_map.json');
      map.value = await compute(parseWorldMap, source);
    } catch (error) {
      // Kara parçaları çizilemese de duraklar ve oyunlar çalışmaya devam eder.
      debugPrint('Harita yüklenemedi: $error');
    }
  }
}
