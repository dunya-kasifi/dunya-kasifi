import 'dart:math';

import '../common/scoring.dart';

/// Hava durumu oyununun bir turu: ipuçlarından havayı bulma ya da havaya göre
/// doğru davranışı seçme. İlk seçenek doğrudur, oyunda karıştırılır.
class WeatherScenario {
  final Difficulty difficulty;

  /// (emoji, metin). Boşsa yalnızca [question] sorulur.
  final List<(String, String)> clues;
  final String question;

  /// (emoji, metin); ilki doğru cevap.
  final List<(String, String)> options;
  final String explanation;

  const WeatherScenario({
    required this.difficulty,
    required this.question,
    required this.options,
    required this.explanation,
    this.clues = const [],
  });
}

const _sunny = ('☀️', 'Güneşli');
const _rainy = ('🌧️', 'Yağmurlu');
const _snowy = ('❄️', 'Karlı');
const _windy = ('🌬️', 'Rüzgârlı');
const _foggy = ('🌫️', 'Sisli');
const _stormy = ('⛈️', 'Fırtınalı');

/// İpuçlarından havayı tahmin etme turları.
const List<WeatherScenario> clueScenarios = [
  WeatherScenario(
    difficulty: Difficulty.easy,
    clues: [
      ('🌡️', 'Termometre 30 dereceyi gösteriyor.'),
      ('👀', 'Gökyüzünde hiç bulut yok.'),
    ],
    question: 'Hava nasıl?',
    options: [_sunny, _snowy, _rainy, _foggy],
    explanation: 'Bulut yoksa güneş ışığı yere kolayca ulaşır.',
  ),
  WeatherScenario(
    difficulty: Difficulty.easy,
    clues: [
      ('☁️', 'Koyu gri bulutlar geldi.'),
      ('💧', 'Camda su damlaları var.'),
    ],
    question: 'Hava nasıl?',
    options: [_rainy, _sunny, _snowy, _windy],
    explanation: 'Buluttaki damlalar ağırlaşınca yağmur olup düşer.',
  ),
  WeatherScenario(
    difficulty: Difficulty.easy,
    clues: [
      ('🌡️', 'Termometre sıfırın altında.'),
      ('⛄', 'Çocuklar kardan adam yapıyor.'),
    ],
    question: 'Hava nasıl?',
    options: [_snowy, _sunny, _windy, _rainy],
    explanation: 'Hava çok soğuyunca bulutlarda kar taneleri oluşur.',
  ),
  WeatherScenario(
    difficulty: Difficulty.easy,
    clues: [
      ('🍃', 'Yapraklar uçuşuyor.'),
      ('🚩', 'Bayraklar dalgalanıyor.'),
    ],
    question: 'Hava nasıl?',
    options: [_windy, _foggy, _snowy, _rainy],
    explanation: 'Rüzgâr, hareket eden havadır.',
  ),
  WeatherScenario(
    difficulty: Difficulty.medium,
    clues: [
      ('🌳', 'Karşıdaki ağaçlar zor görünüyor.'),
      ('🚗', 'Arabalar ışıklarını yakmış, yavaş gidiyor.'),
    ],
    question: 'Hava nasıl?',
    options: [_foggy, _sunny, _windy, _snowy],
    explanation: 'Sis, yere inmiş bir buluta benzer.',
  ),
  WeatherScenario(
    difficulty: Difficulty.medium,
    clues: [
      ('⚡', 'Önce şimşek çaktı.'),
      ('👂', 'Ardından gök gürledi.'),
    ],
    question: 'Hava nasıl?',
    options: [_stormy, _sunny, _foggy, _snowy],
    explanation: 'Işık sesten hızlıdır. Bu yüzden önce şimşeği görürüz.',
  ),
  WeatherScenario(
    difficulty: Difficulty.medium,
    clues: [
      ('🌈', 'Gökkuşağı çıktı.'),
      ('💦', 'Güneş açtı ama yerler ıslak.'),
    ],
    question: 'Az önce ne oldu?',
    options: [
      ('🌧️', 'Yağmur yağdı'),
      ('❄️', 'Kar yağdı'),
      ('🌫️', 'Sis çöktü'),
      ('🌙', 'Gece oldu'),
    ],
    explanation: 'Güneş ışığı su damlalarından geçince renklerine ayrılır.',
  ),
  WeatherScenario(
    difficulty: Difficulty.hard,
    clues: [
      ('📉', 'Barometre hava basıncının düştüğünü gösteriyor.'),
      ('🌡️', 'Hava 15 derece, bulutlar koyulaşıyor.'),
    ],
    question: 'Birazdan hava nasıl olabilir?',
    options: [_rainy, _sunny, _snowy, _foggy],
    explanation: 'Hava basıncı düşünce çoğu zaman yağış yaklaşır.',
  ),
  WeatherScenario(
    difficulty: Difficulty.hard,
    clues: [
      ('🌡️', 'Gece hava sıfırın altına indi.'),
      ('🌱', 'Sabah çimenlerin üzeri incecik beyaz buzla kaplı.'),
    ],
    question: 'Çimenlerdeki bu beyazlık nedir?',
    options: [
      ('❄️', 'Kırağı'),
      ('🌈', 'Gökkuşağı'),
      ('🌧️', 'Yağmur'),
      ('🌫️', 'Sis'),
    ],
    explanation: 'Havadaki nem soğuk yüzeylerde donunca kırağı oluşur.',
  ),
  WeatherScenario(
    difficulty: Difficulty.hard,
    clues: [
      ('☁️', 'Bulutlar karnabahar gibi kabarıp yükseliyor.'),
      ('👂', 'Uzaktan gök gürültüsü geliyor.'),
    ],
    question: 'Hangi hava yaklaşıyor?',
    options: [_stormy, _foggy, _sunny, _snowy],
    explanation: 'Bu dev bulutlara kümülonimbus denir. Fırtına getirebilirler.',
  ),
];

/// Havaya göre hazırlanma turları.
const List<WeatherScenario> actionScenarios = [
  WeatherScenario(
    difficulty: Difficulty.easy,
    question: 'Yarın yağmur yağacak. Çantana ne koyarsın?',
    options: [
      ('☂️', 'Şemsiye'),
      ('🏐', 'Plaj topu'),
      ('🕶️', 'Güneş gözlüğü'),
      ('🎈', 'Balon'),
    ],
    explanation: 'Şemsiye ve yağmurluk bizi kuru tutar.',
  ),
  WeatherScenario(
    difficulty: Difficulty.easy,
    question: 'Dışarıda kar var. Ne takarsın?',
    options: [
      ('🧣', 'Atkı ve eldiven'),
      ('🕶️', 'Deniz gözlüğü'),
      ('👡', 'Sandalet'),
      ('👕', 'İnce tişört'),
    ],
    explanation: 'Kat kat giyinmek vücudumuzun ısısını korur.',
  ),
  WeatherScenario(
    difficulty: Difficulty.easy,
    question: 'Hava çok güneşli ve sıcak. Dışarı çıkarken ne yaparsın?',
    options: [
      ('👒', 'Şapkamı takar, su alırım'),
      ('🧣', 'Atkımı sararım'),
      ('🧤', 'Eldivenimi giyerim'),
      ('☔', 'Yağmurluk giyerim'),
    ],
    explanation: 'Sıcakta gölgede durmak ve bol su içmek iyi gelir.',
  ),
  WeatherScenario(
    difficulty: Difficulty.medium,
    question: 'Gök gürlüyor. Nerede beklemek güvenlidir?',
    options: [
      ('🏠', 'Bir binanın içinde'),
      ('🌳', 'Tek bir ağacın altında'),
      ('🏊', 'Havuzda'),
      ('⛰️', 'Bir tepenin üstünde'),
    ],
    explanation: 'Yıldırım yüksek yerlere düşebilir. Binalar daha güvenlidir.',
  ),
  WeatherScenario(
    difficulty: Difficulty.medium,
    question: 'Yollar buz tutmuş. Nasıl yürürüz?',
    options: [
      ('🐧', 'Küçük ve yavaş adımlarla'),
      ('🏃', 'Koşarak'),
      ('🦘', 'Zıplayarak'),
      ('🙈', 'Gözlerimizi kapatarak'),
    ],
    explanation: 'Penguen gibi küçük adımlar kaymamızı önler.',
  ),
  WeatherScenario(
    difficulty: Difficulty.medium,
    question: 'Çok sert rüzgâr esiyor. Hangisi güvenlidir?',
    options: [
      ('🏠', 'İçeride oyun oynamak'),
      ('🌳', 'Ağaca tırmanmak'),
      ('⛵', 'Denize açılmak'),
      ('☂️', 'Şemsiyeyle koşmak'),
    ],
    explanation: 'Sert rüzgârda dallar ve eşyalar savrulabilir.',
  ),
  WeatherScenario(
    difficulty: Difficulty.hard,
    question: "Aralık ayında Sidney'e gidiyoruz. Bavula ne koyalım?",
    options: [
      ('🕶️', 'Güneş gözlüğü'),
      ('🧤', 'Kalın eldiven'),
      ('⛸️', 'Buz pateni'),
      ('🧣', 'Yün atkı'),
    ],
    explanation: 'Dünyanın güney yarısında aralık ayında yaz yaşanır.',
  ),
  WeatherScenario(
    difficulty: Difficulty.hard,
    question: 'Yüksek bir dağa tırmandıkça hava nasıl değişir?',
    options: [
      ('🌡️', 'Soğur'),
      ('🔥', 'Çok ısınır'),
      ('🌈', 'Renklenir'),
      ('😴', 'Hiç değişmez'),
    ],
    explanation: 'Bu yüzden yüksek dağların tepesinde yazın bile kar olabilir.',
  ),
  WeatherScenario(
    difficulty: Difficulty.hard,
    question: 'Ekvator yakınında hava genellikle nasıldır?',
    options: [
      ('☀️', 'Yıl boyunca sıcak'),
      ('❄️', 'Yıl boyunca karlı'),
      ('🧊', 'Buz gibi soğuk'),
      ('🌙', 'Hep karanlık'),
    ],
    explanation: 'Güneş ışınları ekvatora yıl boyunca dike yakın gelir.',
  ),
];

const int weatherRounds = 6;

/// 3 ipucu ve 3 hazırlık turu, dönüşümlü. Düzeyin kendi soruları önceliklidir;
/// biri bir alt düzeyden gelir.
List<WeatherScenario> buildWeatherRounds(
  Difficulty difficulty, {
  Random? random,
}) {
  final rng = random ?? Random();
  List<WeatherScenario> pick(List<WeatherScenario> source) {
    final own = source.where((s) => s.difficulty == difficulty).toList()
      ..shuffle(rng);
    final lower = source
        .where((s) => s.difficulty.index == difficulty.index - 1)
        .toList()
      ..shuffle(rng);
    final picked = [...lower.take(1), ...own];
    return picked.take(weatherRounds ~/ 2).toList();
  }

  final clues = pick(clueScenarios);
  final actions = pick(actionScenarios);
  return [
    for (var i = 0; i < clues.length; i++) ...[clues[i], actions[i]],
  ];
}
