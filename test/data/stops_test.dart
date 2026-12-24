import 'package:dunya_kasifi/core/data/stop_words.dart';
import 'package:dunya_kasifi/core/data/stops.dart';
import 'package:dunya_kasifi/core/models/explorer_stop.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const expectedIds = [
    'istanbul', 'izmir', 'aydin', 'denizli', 'ankara', 'elazig', //
    'kapadokya', 'trabzon', 'gaziantep', 'antalya',
    'atina', 'roma', 'barselona', 'paris', 'londra', 'kahire', 'nairobi',
    'agra', 'pekin', 'tokyo', 'sidney', 'newyork', 'rio', 'machupicchu',
  ];

  test('duraklar doğru sırada ve benzersiz', () {
    expect(allStops.map((s) => s.id), expectedIds);
    expect(
      allStops.where((s) => s.region == StopRegion.turkiye).map((s) => s.id),
      expectedIds.take(10),
    );
  });

  for (final stop in allStops) {
    group(stop.id, () {
      test('sayılar ve görsel yolu', () {
        expect(stop.imagePath, 'assets/images/cities/${stop.id}.jpeg');
        expect(stop.landmarks, hasLength(3));
        expect(stop.culture, hasLength(4));
        expect(stop.funFacts, hasLength(4));
        expect(stop.phrases, hasLength(3));
        expect(stop.quiz, hasLength(5));
        expect(stop.games, contains(GameType.quiz));
        expect(stop.games.length, inInclusiveRange(3, 4));
        expect(stop.games.toSet(), hasLength(stop.games.length));
      });

      test('boş ya da kırpılmamış metin yok', () {
        final texts = [
          stop.city, stop.country, stop.flagEmoji, stop.tagline, //
          ...stop.funFacts,
          for (final c in [...stop.landmarks, ...stop.culture]) ...[
            c.emoji, c.title, c.description, //
          ],
          for (final p in stop.phrases) ...[p.text, p.meaning],
          for (final q in stop.quiz) ...[
            q.question, q.explanation, ...q.options, //
          ],
        ];
        for (final text in texts) {
          expect(text, isNotEmpty);
          expect(text, text.trim());
          expect(text, isNot(contains('  ')));
          expect(text, isNot(contains('*')));
        }
      });

      test('hafıza kartları için semboller farklı', () {
        final cards = [...stop.landmarks, ...stop.culture];
        expect(cards.map((c) => c.emoji).toSet(), hasLength(cards.length));
        expect(cards.map((c) => c.title).toSet(), hasLength(cards.length));
      });

      test('sorular tutarlı', () {
        expect(stop.quiz.map((q) => q.question).toSet(), hasLength(5));
        for (final q in stop.quiz) {
          expect(q.options.length, inInclusiveRange(3, 4));
          expect(q.options.toSet(), hasLength(q.options.length));
          expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
          expect(q.question, endsWith('?'));
        }
      });

      test('cümleler kısa', () {
        final sentences = [
          ...stop.funFacts,
          for (final c in [...stop.landmarks, ...stop.culture]) c.description,
          for (final q in stop.quiz) ...[q.question, q.explanation],
        ].expand((t) => t.split(RegExp(r'[.!?:]\s')));
        for (final s in sentences) {
          expect(s.split(' ').length, lessThanOrEqualTo(14), reason: s);
        }
      });

      test('koordinat ve dil kodları makul', () {
        final lat = stop.location.latitude;
        final lng = stop.location.longitude;
        if (stop.region == StopRegion.turkiye) {
          expect(lat, inInclusiveRange(36, 42.2));
          expect(lng, inInclusiveRange(26, 45));
          expect(stop.country, 'Türkiye');
          expect(stop.phrases.map((p) => p.languageCode).toSet(), {'tr-TR'});
        } else {
          expect(lat, inInclusiveRange(-60, 70));
          expect(lng, inInclusiveRange(-180, 180));
          for (final p in stop.phrases) {
            expect(p.languageCode, matches(RegExp(r'^[a-z]{2}-[A-Z]{2}$')));
            expect(p.languageCode, isNot('tr-TR'));
          }
        }
      });

      test('kelime oyununun kelimeleri', () {
        final words = stopWords[stop.id]!;
        expect(words, hasLength(3));
        expect(words.map((w) => w.word).toSet(), hasLength(3));
        for (final w in words) {
          expect(w.word,
              matches(RegExp(r'^[abcçdefgğhıijklmnoöprsştuüvyz]{3,7}$')));
          expect(w.clue, isNotEmpty);
          expect(w.emoji, isNotEmpty);
          // İpucu kelimenin kendisini söylemesin.
          expect(w.clue.toLowerCase().split(RegExp(r"[\s,']+")),
              isNot(contains(w.word)));
        }
      });
    });
  }

  test('duraklar birbirinden uzak (koordinat kopyası yok)', () {
    final points = allStops.map((s) => s.location).toSet();
    expect(points, hasLength(allStops.length));
  });

  test('bilgi yarışması her durakta, diğer oyunlar eşit dağılmış', () {
    final counts = {for (final g in GameType.values) g: 0};
    for (final g in allStops.expand((s) => s.games)) {
      counts[g] = counts[g]! + 1;
    }
    expect(counts.remove(GameType.quiz), allStops.length);
    for (final count in counts.values) {
      expect(count, inInclusiveRange(10, 11));
    }
  });
}
