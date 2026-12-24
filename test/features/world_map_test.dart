import 'package:dunya_kasifi/features/map/world_map.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  test('gerçek harita dosyası eksiksiz ve sade okunur', () {
    final map = loadRealMap();
    int points(List<LandShape> shapes) =>
        shapes.fold(0, (sum, shape) => sum + shape.points.length);

    expect(map.dunya.map((s) => s.countryId).toSet().length, greaterThan(150));
    expect(
        map.dunya.where((s) => s.countryId == turkiyeCountryId), hasLength(2));
    expect(map.turkiye.where((s) => s.countryId == turkiyeCountryId),
        hasLength(2));
    for (final shape in [...map.dunya, ...map.turkiye]) {
      expect(shape.points.length, greaterThanOrEqualTo(3));
    }
    // Akıcı kaydırma için üst sınır; dosyada toplam ~66 bin nokta var.
    printOnFailure('${points(map.dunya)} / ${points(map.turkiye)}');
    expect(points(map.dunya), lessThan(25000));
    expect(points(map.turkiye), lessThan(30000));
  });

  test('bozuk halkalar atlanır', () {
    final map = parseWorldMap('''[
      {"id": "792", "name": "a", "rings": [
        [26, 36, 45, 36, 45, 42, 26, 42],
        [26, 36],
        [26, 36, 45, "x", 45, 42],
        [260, 36, 45, 36, 45, 42]
      ]},
      {"id": "1", "rings": null},
      5
    ]''');
    expect(map.dunya, hasLength(1));
    expect(map.turkiye.single.points.first.latitude, 36);
    expect(map.turkiye.single.points.first.longitude, 26);
  });

  test('liste olmayan dosya reddedilir', () {
    expect(() => parseWorldMap('{}'), throwsFormatException);
    expect(() => parseWorldMap('[{'), throwsFormatException);
  });
}
