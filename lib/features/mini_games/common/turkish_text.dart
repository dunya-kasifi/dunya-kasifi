/// Türkçe büyük/küçük harf dönüşümü: i-İ ve ı-I çiftleri korunur.
/// (Dart'ın `toUpperCase` işlevi "i" harfini "I" yapar.)
String turkishUpper(String text) =>
    text.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();

String turkishLower(String text) =>
    text.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();

/// Kelimenin büyük harfleri, sırasıyla.
List<String> turkishLetters(String word) =>
    turkishUpper(word).runes.map(String.fromCharCode).toList();
