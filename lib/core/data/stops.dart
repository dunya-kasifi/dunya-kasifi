import 'package:latlong2/latlong.dart';

import '../models/explorer_stop.dart';

/// Geçici örnek duraklar.
const allStops = <ExplorerStop>[
  ExplorerStop(
    id: 'istanbul',
    city: 'İstanbul',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(41.0082, 28.9784),
    tagline: 'İki kıtayı birleştiren şehirde Boğaz’ı keşfet!',
    imagePath: 'assets/images/cities/istanbul.jpeg',
    games: [GameType.skyMath, GameType.quiz],
    landmarks: [
      CultureCard(
        emoji: '🗼',
        title: 'Galata Kulesi',
        description: 'Şehri tepeden gören tarihi bir taş kule.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🥯',
        title: 'Simit',
        description: 'Susamlı, çıtır çıtır halka ekmek.',
      ),
    ],
    funFacts: ['İstanbul iki kıtada birden yer alır: Avrupa ve Asya.'],
    phrases: [Phrase(text: 'Günaydın!', meaning: 'Sabah selamı')],
    quiz: [],
  ),
  ExplorerStop(
    id: 'izmir',
    city: 'İzmir',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(38.4192, 27.1287),
    tagline: 'Ege’nin incisinde Saat Kulesi’ni bul!',
    imagePath: 'assets/images/cities/izmir.jpeg',
    games: [GameType.weather, GameType.memory],
    landmarks: [],
    culture: [],
    funFacts: [],
    phrases: [],
    quiz: [],
  ),
  ExplorerStop(
    id: 'paris',
    city: 'Paris',
    country: 'Fransa',
    flagEmoji: '🇫🇷',
    region: StopRegion.dunya,
    location: LatLng(48.8566, 2.3522),
    tagline: 'Demirden dev kule seni bekliyor!',
    imagePath: 'assets/images/cities/paris.jpeg',
    games: [GameType.flagMatch, GameType.cloudPainting],
    landmarks: [],
    culture: [],
    funFacts: [],
    phrases: [
      Phrase(text: 'Bonjour', meaning: 'Merhaba', languageCode: 'fr-FR'),
    ],
    quiz: [],
  ),
];
