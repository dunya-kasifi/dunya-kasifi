/// "Kelime Ustası" oyununda harflerinden kurulan kelime ve ipucu.
class WordClue {
  /// Küçük harfle, Türkçe yazımıyla.
  final String word;
  final String emoji;
  final String clue;

  const WordClue({required this.word, required this.emoji, required this.clue});
}

/// Durak id'si -> o durakla ilgili kelimeler.
const Map<String, List<WordClue>> stopWords = {
  'istanbul': [
    WordClue(
      word: 'simit',
      emoji: '🥯',
      clue: 'Susamlı, halka şeklinde bir ekmek',
    ),
    WordClue(
      word: 'vapur',
      emoji: '⛴️',
      clue: "Boğaz'da insan taşıyan gemi",
    ),
    WordClue(
      word: 'martı',
      emoji: '🌊',
      clue: 'Vapurların peşinden uçan beyaz kuş',
    ),
  ],
  'izmir': [
    WordClue(
      word: 'boyoz',
      emoji: '🥐',
      clue: 'İzmir kahvaltısının yuvarlak hamur işi',
    ),
    WordClue(
      word: 'kumru',
      emoji: '🥪',
      clue: 'Hem bir kuş hem de bir sandviç adı',
    ),
    WordClue(
      word: 'saat',
      emoji: '🕰️',
      clue: "Konak Meydanı'ndaki kule bunu gösterir",
    ),
  ],
  'aydin': [
    WordClue(
      word: 'incir',
      emoji: '🌳',
      clue: 'İçi minik çekirdekli, çok tatlı meyve',
    ),
    WordClue(
      word: 'sütun',
      emoji: '🏛️',
      clue: 'Tapınakları taşıyan uzun taş direk',
    ),
    WordClue(
      word: 'deniz',
      emoji: '🌊',
      clue: 'Fokların ve balıkların evi',
    ),
  ],
  'denizli': [
    WordClue(
      word: 'horoz',
      emoji: '🐓',
      clue: "Sabahları öten, Denizli'nin simgesi",
    ),
    WordClue(
      word: 'havlu',
      emoji: '🛁',
      clue: 'Banyodan çıkınca buna sarılırız',
    ),
    WordClue(
      word: 'pamuk',
      emoji: '🏔️',
      clue: "Beyaz, yumuşak; kalesi Denizli'de!",
    ),
  ],
  'ankara': [
    WordClue(
      word: 'keçi',
      emoji: '🐐',
      clue: "Ankara'nın yumuşak tüylü hayvanı",
    ),
    WordClue(
      word: 'armut',
      emoji: '🍐',
      clue: 'Sulu ve tatlı bir kış meyvesi',
    ),
    WordClue(
      word: 'kale',
      emoji: '🏰',
      clue: 'Tepede duran, surlu eski yapı',
    ),
  ],
  'elazig': [
    WordClue(
      word: 'baraj',
      emoji: '⚡',
      clue: 'Suyun gücüyle elektrik üreten yapı',
    ),
    WordClue(
      word: 'köfte',
      emoji: '🍲',
      clue: "Harput'un minik ve lezzetli yemeği",
    ),
    WordClue(
      word: 'ceviz',
      emoji: '🌰',
      clue: 'Orcik tatlısının içindeki yemiş',
    ),
  ],
  'kapadokya': [
    WordClue(
      word: 'balon',
      emoji: '🎈',
      clue: 'Sabahları gökyüzünü süsler',
    ),
    WordClue(
      word: 'çanak',
      emoji: '🏺',
      clue: 'Kilden yapılan kap',
    ),
    WordClue(
      word: 'vadi',
      emoji: '🏞️',
      clue: 'İki tepenin arasındaki çukur yer',
    ),
  ],
  'trabzon': [
    WordClue(
      word: 'hamsi',
      emoji: '🐟',
      clue: "Karadeniz'in minik balığı",
    ),
    WordClue(
      word: 'horon',
      emoji: '💃',
      clue: 'El ele oynanan hızlı halk oyunu',
    ),
    WordClue(
      word: 'yayla',
      emoji: '🏞️',
      clue: 'Yazın gidilen serin dağ yeri',
    ),
  ],
  'gaziantep': [
    WordClue(
      word: 'fıstık',
      emoji: '🥜',
      clue: 'Baklavanın yeşil yemişi',
    ),
    WordClue(
      word: 'mozaik',
      emoji: '🖼️',
      clue: 'Minik taşlardan yapılan resim',
    ),
    WordClue(
      word: 'bakır',
      emoji: '🔨',
      clue: 'Ustaların çekiçle dövdüğü kızıl metal',
    ),
  ],
  'antalya': [
    WordClue(
      word: 'kumsal',
      emoji: '🐢',
      clue: 'Kaplumbağaların yumurta bıraktığı kumluk yer',
    ),
    WordClue(
      word: 'şelale',
      emoji: '💦',
      clue: 'Yüksekten dökülen su',
    ),
    WordClue(
      word: 'yörük',
      emoji: '⛺',
      clue: 'Yazın yaylaya göç eden topluluk',
    ),
  ],
  'atina': [
    WordClue(
      word: 'baykuş',
      emoji: '🦉',
      clue: 'Geceleri uyanık olan bilge kuş',
    ),
    WordClue(
      word: 'heykel',
      emoji: '🏛️',
      clue: 'Taştan ya da mermerden yapılan insan şekli',
    ),
    WordClue(
      word: 'tiyatro',
      emoji: '🎭',
      clue: 'Oyuncuların sahnede oynadığı yer',
    ),
  ],
  'roma': [
    WordClue(
      word: 'çeşme',
      emoji: '⛲',
      clue: "Trevi'de para atılan yer",
    ),
    WordClue(
      word: 'kubbe',
      emoji: '🏛️',
      clue: 'Yuvarlak çatı',
    ),
    WordClue(
      word: 'pizza',
      emoji: '🍕',
      clue: 'Domatesli ve peynirli İtalyan yemeği',
    ),
  ],
  'barselona': [
    WordClue(
      word: 'mozaik',
      emoji: '🦎',
      clue: 'Renkli semenderi kaplayan minik parçalar',
    ),
    WordClue(
      word: 'futbol',
      emoji: '⚽',
      clue: 'Ayakla oynanan top oyunu',
    ),
    WordClue(
      word: 'domates',
      emoji: '🍅',
      clue: 'Ekmeğe sürülen kırmızı ve sulu yiyecek',
    ),
  ],
  'paris': [
    WordClue(
      word: 'peynir',
      emoji: '🧀',
      clue: "Fransa'da yüzlerce çeşidi olan süt ürünü",
    ),
    WordClue(
      word: 'ressam',
      emoji: '🎨',
      clue: 'Resim yapan sanatçı',
    ),
    WordClue(
      word: 'köprü',
      emoji: '🌉',
      clue: 'Nehrin iki yanını birleştirir',
    ),
  ],
  'londra': [
    WordClue(
      word: 'otobüs',
      emoji: '🚌',
      clue: "Londra'da kırmızı ve iki katlı taşıt",
    ),
    WordClue(
      word: 'köprü',
      emoji: '🌉',
      clue: 'Gemiler geçerken ortadan açılır',
    ),
    WordClue(
      word: 'yağmur',
      emoji: '☔',
      clue: 'Bulutlardan damla damla düşer',
    ),
  ],
  'kahire': [
    WordClue(
      word: 'piramit',
      emoji: '🔺',
      clue: 'Firavunların üçgen yüzlü dev yapısı',
    ),
    WordClue(
      word: 'papirüs',
      emoji: '📜',
      clue: 'Eski Mısırlıların kâğıdı',
    ),
    WordClue(
      word: 'çöl',
      emoji: '🐪',
      clue: 'Develerin yürüdüğü kumlu, kurak yer',
    ),
  ],
  'nairobi': [
    WordClue(
      word: 'zürafa',
      emoji: '🦒',
      clue: 'En uzun boylu hayvan',
    ),
    WordClue(
      word: 'safari',
      emoji: '🦁',
      clue: 'Vahşi hayvanları görmek için yapılan gezi',
    ),
    WordClue(
      word: 'boncuk',
      emoji: '📿',
      clue: 'Takı yapılan küçük renkli tane',
    ),
  ],
  'agra': [
    WordClue(
      word: 'mermer',
      emoji: '🕌',
      clue: "Tac Mahal'in parlak beyaz taşı",
    ),
    WordClue(
      word: 'baharat',
      emoji: '🌶️',
      clue: 'Yemeklere koku ve tat verir',
    ),
    WordClue(
      word: 'kumaş',
      emoji: '👗',
      clue: 'Sari bundan yapılır',
    ),
  ],
  'pekin': [
    WordClue(
      word: 'ejderha',
      emoji: '🏮',
      clue: 'Çin masallarının uzun, uçan kahramanı',
    ),
    WordClue(
      word: 'pusula',
      emoji: '🧭',
      clue: 'Yönümüzü gösteren alet',
    ),
    WordClue(
      word: 'uçurtma',
      emoji: '🌬️',
      clue: 'Rüzgârda ipiyle uçan oyuncak',
    ),
  ],
  'tokyo': [
    WordClue(
      word: 'kimono',
      emoji: '👘',
      clue: 'Japonların kuşaklı geleneksel giysisi',
    ),
    WordClue(
      word: 'yelpaze',
      emoji: '🌸',
      clue: 'Sallayınca serinleten süslü eşya',
    ),
    WordClue(
      word: 'tapınak',
      emoji: '🏮',
      clue: 'Sensoji böyle bir yapıdır',
    ),
  ],
  'sidney': [
    WordClue(
      word: 'kanguru',
      emoji: '🦘',
      clue: 'Kesesinde yavru taşıyan zıpzıp hayvan',
    ),
    WordClue(
      word: 'yelken',
      emoji: '⛵',
      clue: "Opera Binası'nın çatısı buna benzer",
    ),
    WordClue(
      word: 'okyanus',
      emoji: '🏄',
      clue: 'Denizden de büyük su',
    ),
  ],
  'newyork': [
    WordClue(
      word: 'heykel',
      emoji: '🗽',
      clue: 'Elinde meşale tutan ünlü eser',
    ),
    WordClue(
      word: 'sincap',
      emoji: '🌳',
      clue: 'Parkta fındık toplayan kabarık kuyruklu hayvan',
    ),
    WordClue(
      word: 'tiyatro',
      emoji: '🎭',
      clue: 'Broadway bununla ünlüdür',
    ),
  ],
  'rio': [
    WordClue(
      word: 'papağan',
      emoji: '🦜',
      clue: 'Sesleri taklit eden renkli kuş',
    ),
    WordClue(
      word: 'futbol',
      emoji: '⚽',
      clue: "Brezilya'da çok sevilen top oyunu",
    ),
    WordClue(
      word: 'kumsal',
      emoji: '🏖️',
      clue: "Kopakabana'nın kumlu kıyısı",
    ),
  ],
  'machupicchu': [
    WordClue(
      word: 'patates',
      emoji: '🥔',
      clue: "And Dağları'ndan dünyaya yayılan sebze",
    ),
    WordClue(
      word: 'basamak',
      emoji: '⛰️',
      clue: 'Merdivende üstüne bastığımız yer',
    ),
    WordClue(
      word: 'dokuma',
      emoji: '🧶',
      clue: 'Renkli yünlerle yapılan el işi',
    ),
  ],
};
