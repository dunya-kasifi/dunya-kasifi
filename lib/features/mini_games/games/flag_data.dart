import 'dart:math';

import '../../../core/data/stops.dart';
import '../../../core/models/explorer_stop.dart';
import '../common/scoring.dart';

class Country {
  final String flag;
  final String name;
  final String capital;

  const Country(this.flag, this.name, this.capital);
}

/// Duraklardaki ülkeler ve çocukların sık duyduğu birkaç ülke daha.
const List<Country> countries = [
  Country('🇹🇷', 'Türkiye', 'Ankara'),
  Country('🇬🇷', 'Yunanistan', 'Atina'),
  Country('🇮🇹', 'İtalya', 'Roma'),
  Country('🇪🇸', 'İspanya', 'Madrid'),
  Country('🇫🇷', 'Fransa', 'Paris'),
  Country('🇬🇧', 'Birleşik Krallık', 'Londra'),
  Country('🇪🇬', 'Mısır', 'Kahire'),
  Country('🇰🇪', 'Kenya', 'Nairobi'),
  Country('🇮🇳', 'Hindistan', 'Yeni Delhi'),
  Country('🇨🇳', 'Çin', 'Pekin'),
  Country('🇯🇵', 'Japonya', 'Tokyo'),
  Country('🇦🇺', 'Avustralya', 'Kanberra'),
  Country('🇺🇸', 'Amerika Birleşik Devletleri', 'Washington'),
  Country('🇧🇷', 'Brezilya', 'Brasilia'),
  Country('🇵🇪', 'Peru', 'Lima'),
  Country('🇩🇪', 'Almanya', 'Berlin'),
  Country('🇵🇹', 'Portekiz', 'Lizbon'),
  Country('🇨🇦', 'Kanada', 'Ottawa'),
  Country('🇦🇷', 'Arjantin', 'Buenos Aires'),
  Country('🇲🇽', 'Meksika', 'Meksiko'),
  Country('🇰🇷', 'Güney Kore', 'Seul'),
  Country('🇨🇭', 'İsviçre', 'Bern'),
  Country('🇸🇪', 'İsveç', 'Stockholm'),
  Country('🇦🇿', 'Azerbaycan', 'Bakü'),
  Country('🇲🇦', 'Fas', 'Rabat'),
];

class FlagRound {
  final Country answer;
  final List<Country> options;

  /// true: ülke adı sorulur, bayrak seçilir. false: tersi.
  final bool pickFlag;

  const FlagRound({
    required this.answer,
    required this.options,
    required this.pickFlag,
  });
}

/// İlk soru hep durağın kendi ülkesidir; diğerleri önce gezilen ülkelerden,
/// sonra ek ülkelerden gelir. Cevaplar tekrarlanmaz.
List<FlagRound> buildFlagRounds(ExplorerStop stop, {Random? random}) {
  final rng = random ?? Random();
  final difficulty = difficultyFor(stop);
  final roundCount = difficulty == Difficulty.easy ? 5 : 6;
  final optionCount = difficulty == Difficulty.easy ? 3 : 4;

  final own = countries.firstWhere(
    (c) => c.flag == stop.flagEmoji,
    orElse: () => countries.first,
  );
  final visitedFlags = {for (final s in allStops) s.flagEmoji};
  final others = countries.where((c) => c.flag != own.flag).toList()
    ..shuffle(rng);
  final familiar = others.where((c) => visitedFlags.contains(c.flag));
  final extra = others.where((c) => !visitedFlags.contains(c.flag));
  final extraCount = difficulty.index;
  final answers = [
    own,
    ...familiar.take(roundCount - 1 - extraCount),
    ...extra.take(extraCount),
  ];

  return [
    for (final (i, answer) in answers.indexed)
      FlagRound(
        answer: answer,
        pickFlag: difficulty != Difficulty.easy && i.isOdd,
        options: [
          answer,
          ...(countries.where((c) => c.flag != answer.flag).toList()
                ..shuffle(rng))
              .take(optionCount - 1),
        ]..shuffle(rng),
      ),
  ];
}
