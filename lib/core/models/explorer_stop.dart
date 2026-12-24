import 'package:latlong2/latlong.dart';

/// Haritanın iki katmanı: önce Türkiye, sonra dünya.
enum StopRegion { turkiye, dunya }

/// Uygulamadaki tüm mini oyunlar.
enum GameType {
  skyMath,
  weather,
  cloudPainting,
  memory,
  quiz,
  flagMatch,
  wordBuilder,
}

class QuizQuestion {
  final String question;

  /// Her zaman 3 veya 4 seçenek; doğru cevap [correctIndex].
  final List<String> options;
  final int correctIndex;

  /// Cevaptan sonra gösterilen kısa, öğretici açıklama.
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

/// Yemek, kıyafet ya da yapı gibi tek bir kültür kartı.
class CultureCard {
  final String emoji;
  final String title;
  final String description;

  const CultureCard({
    required this.emoji,
    required this.title,
    required this.description,
  });
}

class Phrase {
  final String text;
  final String meaning;

  /// Cihazdaki seslendirme için dil kodu (ör. `fr-FR`).
  final String languageCode;

  const Phrase({
    required this.text,
    required this.meaning,
    this.languageCode = 'tr-TR',
  });
}

/// Haritadaki bir durak (şehir). İçerik `lib/core/data/stops.dart` içindedir.
class ExplorerStop {
  final String id;
  final String city;
  final String country;
  final String flagEmoji;
  final StopRegion region;
  final LatLng location;

  /// Kartlarda görünen tek cümlelik davet.
  final String tagline;

  /// `assets/images/cities/<id>.jpeg`
  final String imagePath;

  /// Bu duraktaki oyunlar (3 ya da 4 adet, tekrarsız).
  final List<GameType> games;
  final List<CultureCard> landmarks;
  final List<CultureCard> culture;
  final List<String> funFacts;
  final List<Phrase> phrases;
  final List<QuizQuestion> quiz;

  const ExplorerStop({
    required this.id,
    required this.city,
    required this.country,
    required this.flagEmoji,
    required this.region,
    required this.location,
    required this.tagline,
    required this.imagePath,
    required this.games,
    required this.landmarks,
    required this.culture,
    required this.funFacts,
    required this.phrases,
    required this.quiz,
  });
}

/// Bir mini oyunun sonucu. [stars] 1–3 arasıdır: oyun bittiyse en az 1.
class GameResult {
  final GameType type;
  final int stars;
  final int score;

  const GameResult({
    required this.type,
    required this.stars,
    required this.score,
  }) : assert(stars >= 1 && stars <= 3);
}
