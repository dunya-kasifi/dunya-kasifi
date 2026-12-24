import 'package:latlong2/latlong.dart';

import '../models/explorer_stop.dart';

/// Dünya durakları, seyahat sırasıyla.
const List<ExplorerStop> dunyaStops = [
  ExplorerStop(
    id: 'atina',
    city: 'Atina',
    country: 'Yunanistan',
    flagEmoji: '🇬🇷',
    region: StopRegion.dunya,
    location: LatLng(37.9838, 23.7275),
    tagline: 'Olimpiyatların şehrinde tarihe yolculuk yapalım!',
    imagePath: 'assets/images/cities/atina.jpeg',
    games: [
      GameType.quiz,
      GameType.memory,
      GameType.flagMatch,
      GameType.weather,
    ],
    landmarks: [
      CultureCard(
        emoji: '🏛️',
        title: 'Parthenon',
        description:
            'Akropolis tepesindeki mermer tapınak. Yaklaşık 2500 yaşındadır.',
      ),
      CultureCard(
        emoji: '🏟️',
        title: 'Panathinaiko Stadyumu',
        description:
            'Tamamen mermerden yapılmış bir stadyum. 1896 Olimpiyatları burada düzenlendi.',
      ),
      CultureCard(
        emoji: '🌬️',
        title: 'Rüzgârlar Kulesi',
        description:
            'Sekiz kenarlı eski bir kule. Her kenarında bir rüzgâr kabartması var.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🍢',
        title: 'Suvlaki',
        description: 'Şişte pişen küçük et parçaları. Pideyle birlikte yenir.',
      ),
      CultureCard(
        emoji: '🦉',
        title: 'Baykuş',
        description:
            "Eski Atina'da bilgeliğin simgesiydi. Paraların üzerinde bile resmi vardı.",
      ),
      CultureCard(
        emoji: '🎭',
        title: 'Tiyatro',
        description:
            'Eski Yunanlar tiyatroyu çok severdi. Oyuncular maske takardı.',
      ),
      CultureCard(
        emoji: '🌿',
        title: 'Zeytin dalı',
        description:
            'Barışın simgesidir. Eskiden yarışları kazananlara zeytin dalından taç verilirdi.',
      ),
    ],
    funFacts: [
      "İlk modern Olimpiyat Oyunları 1896'da Atina'da yapıldı.",
      "Maraton koşusu yaklaşık 42 kilometredir. Adı Yunanistan'daki Maraton'dan gelir.",
      'Yunan alfabesinde 24 harf vardır.',
      "Yunanistan'ın binlerce adası vardır.",
    ],
    phrases: [
      Phrase(
        text: 'Γεια σου',
        meaning: 'Merhaba (ya su)',
        languageCode: 'el-GR',
      ),
      Phrase(
        text: 'Ευχαριστώ',
        meaning: 'Teşekkürler (efharisto)',
        languageCode: 'el-GR',
      ),
      Phrase(
        text: 'Πάμε!',
        meaning: 'Haydi gidelim! (pame)',
        languageCode: 'el-GR',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'İlk modern Olimpiyatlar hangi şehirde yapıldı?',
        options: [
          'Tokyo',
          'Atina',
          'Paris',
        ],
        correctIndex: 1,
        explanation: "İlk modern Olimpiyatlar 1896'da Atina'da yapıldı.",
      ),
      QuizQuestion(
        question: "Eski Atina'da hangi hayvan bilgeliğin simgesiydi?",
        options: [
          'Baykuş',
          'Balık',
          'Tavşan',
        ],
        correctIndex: 0,
        explanation: "Baykuş, tanrıça Athena'nın kuşu sayılırdı.",
      ),
      QuizQuestion(
        question: 'Parthenon hangi tepededir?',
        options: [
          'Uludağ',
          'Everest',
          'Akropolis',
        ],
        correctIndex: 2,
        explanation: 'Akropolis, "yüksek şehir" demektir.',
      ),
      QuizQuestion(
        question: 'Zeytin dalı neyin simgesidir?',
        options: [
          'Barışın',
          'Yağmurun',
          'Uykunun',
        ],
        correctIndex: 0,
        explanation: 'Bugün de zeytin dalı uzatmak "barışalım" demektir.',
      ),
      QuizQuestion(
        question: 'Maraton nedir?',
        options: [
          'Bir çeşit çorba',
          'Uzun bir koşu',
          'Bir müzik aleti',
        ],
        correctIndex: 1,
        explanation: 'Maraton yaklaşık 42 kilometre sürer.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'roma',
    city: 'Roma',
    country: 'İtalya',
    flagEmoji: '🇮🇹',
    region: StopRegion.dunya,
    location: LatLng(41.9028, 12.4964),
    tagline: "Pizza kokulu sokaklarda Kolezyum'u bulalım!",
    imagePath: 'assets/images/cities/roma.jpeg',
    games: [
      GameType.wordBuilder,
      GameType.cloudPainting,
      GameType.quiz,
    ],
    landmarks: [
      CultureCard(
        emoji: '🏟️',
        title: 'Kolezyum',
        description:
            'Romalıların dev gösteri alanı. Yaklaşık 50 bin kişi alırdı.',
      ),
      CultureCard(
        emoji: '⛲',
        title: 'Trevi Çeşmesi',
        description: 'Ziyaretçiler dilek tutar ve suya bozuk para atar.',
      ),
      CultureCard(
        emoji: '🏛️',
        title: 'Pantheon',
        description:
            'Kubbesinin tam ortasında kocaman yuvarlak bir delik vardır.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🍕',
        title: 'Pizza',
        description:
            "İncecik hamur, domates ve peynir. İtalya'nın dünyaca ünlü yemeği.",
      ),
      CultureCard(
        emoji: '🍨',
        title: 'Gelato',
        description: 'Yumuşacık İtalyan dondurması. Onlarca çeşidi vardır.',
      ),
      CultureCard(
        emoji: '🐺',
        title: 'Kurt efsanesi',
        description:
            "Efsaneye göre Roma'yı kuran ikizleri bir dişi kurt büyüttü.",
      ),
      CultureCard(
        emoji: '🛵',
        title: 'Skuter',
        description: "Roma'nın dar sokaklarında küçük motorlarla gezilir.",
      ),
    ],
    funFacts: [
      'Dünyanın en küçük ülkesi Vatikan, Roma şehrinin içindedir.',
      "Trevi Çeşmesi'nden toplanan paralar yardım için kullanılır.",
      'Roma\'ya "Ebedî Şehir" de denir.',
      'İtalya haritada bir çizmeye benzer.',
    ],
    phrases: [
      Phrase(
        text: 'Ciao!',
        meaning: 'Merhaba ya da hoşça kal! (çav)',
        languageCode: 'it-IT',
      ),
      Phrase(
        text: 'Grazie',
        meaning: 'Teşekkürler (gratsiye)',
        languageCode: 'it-IT',
      ),
      Phrase(
        text: 'Mamma mia!',
        meaning: 'Vay canına! (mamma mia)',
        languageCode: 'it-IT',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Haritada İtalya neye benzer?',
        options: [
          'Çizmeye',
          'Yıldıza',
          'Elmaya',
        ],
        correctIndex: 0,
        explanation: "Çizmenin burnu Sicilya Adası'na bakar.",
      ),
      QuizQuestion(
        question: "Trevi Çeşmesi'ne ne atılır?",
        options: [
          'Pizza',
          'Bozuk para',
          'Top',
        ],
        correctIndex: 1,
        explanation: 'Toplanan paralarla ihtiyacı olanlara yardım edilir.',
      ),
      QuizQuestion(
        question: 'Dünyanın en küçük ülkesi hangisidir?',
        options: [
          'İtalya',
          'Türkiye',
          'Vatikan',
        ],
        correctIndex: 2,
        explanation: "Vatikan'ı yürüyerek gezebilirsin.",
      ),
      QuizQuestion(
        question: '"Gelato" nedir?',
        options: [
          'Dondurma',
          'Ayakkabı',
          'Köprü',
        ],
        correctIndex: 0,
        explanation: 'Gelato, İtalyanca dondurma demektir.',
      ),
      QuizQuestion(
        question: "Pantheon'un kubbesinde ne vardır?",
        options: [
          'Bir ağaç',
          'Yuvarlak bir delik',
          'Bir saat',
        ],
        correctIndex: 1,
        explanation: 'Gün ışığı içeri bu delikten girer.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'barselona',
    city: 'Barselona',
    country: 'İspanya',
    flagEmoji: '🇪🇸',
    region: StopRegion.dunya,
    location: LatLng(41.3874, 2.1686),
    tagline: 'Rengârenk mozaiklerin şehrinde ejderhayı bulalım!',
    imagePath: 'assets/images/cities/barselona.jpeg',
    games: [
      GameType.quiz,
      GameType.skyMath,
      GameType.memory,
      GameType.flagMatch,
    ],
    landmarks: [
      CultureCard(
        emoji: '⛪',
        title: 'Sagrada Familia',
        description:
            "Mimar Gaudí'nin ünlü kilisesi. İçindeki sütunlar ağaçlara benzer.",
      ),
      CultureCard(
        emoji: '🦎',
        title: 'Park Güell',
        description:
            'Girişinde mozaik kaplı renkli bir semender seni karşılar.',
      ),
      CultureCard(
        emoji: '🏠',
        title: 'Casa Batlló',
        description: 'Çatısı ejderha sırtına benzeyen, masal gibi bir ev.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🍅',
        title: 'Domatesli ekmek',
        description:
            'Ekmeğin üzerine domates sürülür, zeytinyağı eklenir. Basit ve lezzetlidir!',
      ),
      CultureCard(
        emoji: '🤸',
        title: 'İnsan kuleleri',
        description:
            'İnsanlar omuz omuza çıkarak yüksek kuleler kurar. Herkes birbirine yardım eder.',
      ),
      CultureCard(
        emoji: '🌹',
        title: 'Kitap ve gül günü',
        description: "23 Nisan'da insanlar birbirine kitap ve gül hediye eder.",
      ),
      CultureCard(
        emoji: '⚽',
        title: 'Futbol',
        description: "Barselona'da çocuklar da büyükler de futbolu çok sever.",
      ),
    ],
    funFacts: [
      "Sagrada Familia'nın yapımına 1882'de başlandı.",
      "Barselona'da hem Katalanca hem İspanyolca konuşulur.",
      'Gaudí, binalarını doğadan ilham alarak tasarladı.',
      "Barselona 1992'de Yaz Olimpiyatları'na ev sahipliği yaptı.",
    ],
    phrases: [
      Phrase(
        text: '¡Hola!',
        meaning: 'Merhaba! (ola)',
        languageCode: 'es-ES',
      ),
      Phrase(
        text: 'Gracias',
        meaning: 'Teşekkürler (grasyas)',
        languageCode: 'es-ES',
      ),
      Phrase(
        text: '¡Vamos!',
        meaning: 'Haydi! (bamos)',
        languageCode: 'es-ES',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: "Sagrada Familia'nın ünlü mimarı kimdir?",
        options: [
          'Mimar Sinan',
          'Antoni Gaudí',
          'Leonardo da Vinci',
        ],
        correctIndex: 1,
        explanation: 'Gaudí hayatının büyük bölümünü bu yapıya verdi.',
      ),
      QuizQuestion(
        question: "Park Güell'in girişinde hangi renkli hayvan var?",
        options: [
          'Semender',
          'Fil',
          'Penguen',
        ],
        correctIndex: 0,
        explanation: 'Üzeri renkli mozaiklerle kaplıdır.',
      ),
      QuizQuestion(
        question: 'İnsan kuleleri nasıl yapılır?',
        options: [
          'Tuğlayla',
          'Kumla',
          'Omuz omuza çıkarak',
        ],
        correctIndex: 2,
        explanation: 'Bu gelenekte ekip çalışması çok önemlidir.',
      ),
      QuizQuestion(
        question: "Barselona'da 23 Nisan'da ne hediye edilir?",
        options: [
          'Kitap ve gül',
          'Kar topu',
          'Şemsiye',
        ],
        correctIndex: 0,
        explanation: "Aynı gün biz de Çocuk Bayramı'nı kutlarız!",
      ),
      QuizQuestion(
        question: 'Barselona hangi ülkededir?',
        options: [
          'Portekiz',
          'İspanya',
          'Meksika',
        ],
        correctIndex: 1,
        explanation: "Barselona, İspanya'nın Akdeniz kıyısındadır.",
      ),
    ],
  ),
  ExplorerStop(
    id: 'paris',
    city: 'Paris',
    country: 'Fransa',
    flagEmoji: '🇫🇷',
    region: StopRegion.dunya,
    location: LatLng(48.8566, 2.3522),
    tagline: "Eyfel Kulesi'nin tepesinden el sallayalım!",
    imagePath: 'assets/images/cities/paris.jpeg',
    games: [
      GameType.quiz,
      GameType.weather,
      GameType.wordBuilder,
      GameType.cloudPainting,
    ],
    landmarks: [
      CultureCard(
        emoji: '🗼',
        title: 'Eyfel Kulesi',
        description: "Demirden yapılmış 330 metrelik bir kule. 1889'da açıldı.",
      ),
      CultureCard(
        emoji: '🖼️',
        title: 'Louvre Müzesi',
        description:
            'Dünyanın en çok gezilen müzesi. Mona Lisa tablosu buradadır.',
      ),
      CultureCard(
        emoji: '⛪',
        title: 'Notre-Dame Katedrali',
        description:
            "850 yıldan eski bir katedral. Onarıldı ve 2024'te yeniden açıldı.",
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🥐',
        title: 'Kruvasan',
        description: 'Hilal şeklinde, kat kat ve tereyağlı bir çörek.',
      ),
      CultureCard(
        emoji: '🥖',
        title: 'Baget',
        description: 'Uzun ve ince, kabuğu çıtır bir ekmek.',
      ),
      CultureCard(
        emoji: '🎨',
        title: 'Ressamlar',
        description: 'Montmartre tepesinde ressamlar sokakta resim yapar.',
      ),
      CultureCard(
        emoji: '🧀',
        title: 'Peynir',
        description: "Fransa'da yüzlerce çeşit peynir vardır.",
      ),
    ],
    funFacts: [
      'Eyfel Kulesi yazın sıcaktan birkaç santim uzar.',
      "Paris'in içinden Sen Nehri geçer.",
      "Louvre'un girişinde camdan bir piramit vardır.",
      'Eyfel Kulesi geceleri binlerce ışıkla parlar.',
    ],
    phrases: [
      Phrase(
        text: 'Bonjour!',
        meaning: 'Merhaba, iyi günler! (bonjur)',
        languageCode: 'fr-FR',
      ),
      Phrase(
        text: 'Merci',
        meaning: 'Teşekkürler (mersi)',
        languageCode: 'fr-FR',
      ),
      Phrase(
        text: 'Oh là là !',
        meaning: 'Vay canına! (o la la)',
        languageCode: 'fr-FR',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Eyfel Kulesi neyden yapılmıştır?',
        options: [
          'Tahtadan',
          'Demirden',
          'Camdan',
        ],
        correctIndex: 1,
        explanation: 'Kulede 18 binden fazla demir parça vardır.',
      ),
      QuizQuestion(
        question: 'Mona Lisa tablosu hangi müzededir?',
        options: [
          'Louvre Müzesi',
          'Zeugma Müzesi',
          'Uzay Müzesi',
        ],
        correctIndex: 0,
        explanation: 'Tabloyu Leonardo da Vinci yaptı.',
      ),
      QuizQuestion(
        question: "Paris'in içinden hangi nehir geçer?",
        options: [
          'Nil',
          'Amazon',
          'Sen',
        ],
        correctIndex: 2,
        explanation: 'Nehirde tekneyle şehir turu yapılır.',
      ),
      QuizQuestion(
        question: 'Kruvasan hangi şekle benzer?',
        options: [
          'Hilale',
          'Kareye',
          'Üçgene',
        ],
        correctIndex: 0,
        explanation: 'Hilal, ayın incecik göründüğü şeklidir.',
      ),
      QuizQuestion(
        question: "Yazın Eyfel Kulesi'ne ne olur?",
        options: [
          'Erir',
          'Biraz uzar',
          'Mavi olur',
        ],
        correctIndex: 1,
        explanation: 'Demir ısınınca genleşir, yani biraz büyür.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'londra',
    city: 'Londra',
    country: 'Birleşik Krallık',
    flagEmoji: '🇬🇧',
    region: StopRegion.dunya,
    location: LatLng(51.5074, -0.1278),
    tagline: "İngiltere'nin başkentinde kırmızı otobüse binelim!",
    imagePath: 'assets/images/cities/londra.jpeg',
    games: [
      GameType.quiz,
      GameType.skyMath,
      GameType.memory,
    ],
    landmarks: [
      CultureCard(
        emoji: '🕰️',
        title: 'Big Ben',
        description:
            "Aslında kulenin içindeki dev çanın adıdır. Kulenin adı Elizabeth Kulesi'dir.",
      ),
      CultureCard(
        emoji: '🌉',
        title: 'Tower Bridge',
        description: 'Büyük gemiler geçerken ortadan ikiye açılan bir köprü.',
      ),
      CultureCard(
        emoji: '🎡',
        title: 'London Eye',
        description:
            'Nehir kıyısında kocaman bir dönme dolap. 135 metre yüksekliğindedir.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🚌',
        title: 'Kırmızı otobüs',
        description:
            "İki katlı otobüsler Londra'nın simgesidir. Üst kattan manzara harikadır.",
      ),
      CultureCard(
        emoji: '💂',
        title: 'Kraliyet muhafızı',
        description:
            'Uzun, siyah ve tüylü bir şapka takar. Görev başında neredeyse hiç kıpırdamaz.',
      ),
      CultureCard(
        emoji: '☕',
        title: 'Beş çayı',
        description:
            'Öğleden sonra sütlü çay içilir, küçük sandviçler ve kekler yenir.',
      ),
      CultureCard(
        emoji: '🐿️',
        title: 'Sincaplar',
        description: "Londra'nın büyük parklarında sincaplar koşturur.",
      ),
    ],
    funFacts: [
      "Dünyanın ilk metrosu 1863'te Londra'da açıldı.",
      "Londra'nın içinden Thames Nehri geçer.",
      "Dünyanın saat ayarı, Londra'daki Greenwich'e göre yapılmıştır.",
      "Londra'da trafik soldan akar.",
    ],
    phrases: [
      Phrase(
        text: 'Hello!',
        meaning: 'Merhaba! (helo)',
        languageCode: 'en-GB',
      ),
      Phrase(
        text: 'Thank you',
        meaning: 'Teşekkür ederim (tenk yu)',
        languageCode: 'en-GB',
      ),
      Phrase(
        text: 'Brilliant!',
        meaning: 'Harika! (brilyınt)',
        languageCode: 'en-GB',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Dünyanın ilk metrosu hangi şehirde açıldı?',
        options: [
          'Londra',
          'Kahire',
          'Rio',
        ],
        correctIndex: 0,
        explanation: "Londra metrosu 1863'ten beri çalışıyor.",
      ),
      QuizQuestion(
        question: "Londra'nın ünlü otobüsleri ne renktir?",
        options: [
          'Mor',
          'Kırmızı',
          'Yeşil',
        ],
        correctIndex: 1,
        explanation: 'Çoğu iki katlıdır.',
      ),
      QuizQuestion(
        question: 'Tower Bridge neden açılır?',
        options: [
          'Kuşlar için',
          'Yağmur için',
          'Gemiler geçsin diye',
        ],
        correctIndex: 2,
        explanation: 'Köprünün yolu iki yana kalkar.',
      ),
      QuizQuestion(
        question: 'Big Ben aslında neyin adıdır?',
        options: [
          'Dev bir çanın',
          'Bir kralın',
          'Bir otobüsün',
        ],
        correctIndex: 0,
        explanation: 'Çan 13 tondan ağırdır.',
      ),
      QuizQuestion(
        question: "Londra'dan hangi nehir geçer?",
        options: [
          'Fırat',
          'Thames',
          'Nil',
        ],
        correctIndex: 1,
        explanation: 'Thames kıyısında pek çok ünlü yapı vardır.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'kahire',
    city: 'Kahire',
    country: 'Mısır',
    flagEmoji: '🇪🇬',
    region: StopRegion.dunya,
    location: LatLng(30.0444, 31.2357),
    tagline: 'Piramitlerin sırrını çözmeye hazır mısın?',
    imagePath: 'assets/images/cities/kahire.jpeg',
    games: [
      GameType.quiz,
      GameType.flagMatch,
      GameType.weather,
      GameType.wordBuilder,
    ],
    landmarks: [
      CultureCard(
        emoji: '🔺',
        title: 'Giza Piramitleri',
        description:
            'Yaklaşık 4500 yıl önce firavunlar için yapılan dev taş mezarlar.',
      ),
      CultureCard(
        emoji: '🦁',
        title: 'Sfenks',
        description: 'Aslan vücutlu, insan başlı kocaman bir heykel.',
      ),
      CultureCard(
        emoji: '🏺',
        title: 'Büyük Mısır Müzesi',
        description:
            "Piramitlerin yakınında. Tutankhamun'un hazineleri burada sergilenir.",
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🐪',
        title: 'Deve',
        description:
            'Çölde günlerce susuz yürüyebilir. Hörgücünde yağ depolar.',
      ),
      CultureCard(
        emoji: '🍲',
        title: 'Koşari',
        description: 'Pirinç, mercimek, makarna ve domates sosu bir arada!',
      ),
      CultureCard(
        emoji: '📜',
        title: 'Papirüs',
        description:
            'Nil kıyısında yetişen bitkiden yapılan çok eski bir kâğıt.',
      ),
      CultureCard(
        emoji: '⛵',
        title: 'Feluka',
        description: "Nil Nehri'nde rüzgârla giden yelkenli tekne.",
      ),
    ],
    funFacts: [
      "Büyük Piramit'te 2 milyondan fazla taş blok vardır.",
      'Nil, dünyanın en uzun nehirlerinden biridir.',
      'Eski Mısırlılar hiyeroglif denen resimli bir yazı kullanırdı.',
      'Arapça sağdan sola doğru yazılır.',
    ],
    phrases: [
      Phrase(
        text: 'مرحبا',
        meaning: 'Merhaba (merhaba) – Türkçedeki gibi!',
        languageCode: 'ar-SA',
      ),
      Phrase(
        text: 'شكرا',
        meaning: 'Teşekkürler (şükran)',
        languageCode: 'ar-SA',
      ),
      Phrase(
        text: 'يلا',
        meaning: 'Haydi! (yalla)',
        languageCode: 'ar-SA',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Piramitler kimler için yapıldı?',
        options: [
          'Firavunlar',
          'Korsanlar',
          'Astronotlar',
        ],
        correctIndex: 0,
        explanation: "Firavunlar eski Mısır'ın krallarıydı.",
      ),
      QuizQuestion(
        question: "Sfenks'in vücudu hangi hayvana benzer?",
        options: [
          'Kediye',
          'Aslana',
          'Balığa',
        ],
        correctIndex: 1,
        explanation: 'Başı insan, vücudu aslan şeklindedir.',
      ),
      QuizQuestion(
        question: 'Deve hörgücünde ne depolar?',
        options: [
          'Su',
          'Kum',
          'Yağ',
        ],
        correctIndex: 2,
        explanation: 'Deve bu yağı enerji olarak kullanır.',
      ),
      QuizQuestion(
        question: "Kahire'den hangi nehir geçer?",
        options: [
          'Nil',
          'Thames',
          'Sen',
        ],
        correctIndex: 0,
        explanation: "Eski Mısırlılar Nil'in kıyısında tarım yapardı.",
      ),
      QuizQuestion(
        question: 'Eski Mısırlıların resimli yazısına ne denir?',
        options: [
          'Alfabe',
          'Hiyeroglif',
          'Bulmaca',
        ],
        correctIndex: 1,
        explanation: 'Her resim bir ses ya da anlam taşırdı.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'nairobi',
    city: 'Nairobi',
    country: 'Kenya',
    flagEmoji: '🇰🇪',
    region: StopRegion.dunya,
    location: LatLng(-1.2921, 36.8219),
    tagline: 'Zürafalarla tanışmak için safariye çıkalım!',
    imagePath: 'assets/images/cities/nairobi.jpeg',
    games: [
      GameType.cloudPainting,
      GameType.quiz,
      GameType.skyMath,
    ],
    landmarks: [
      CultureCard(
        emoji: '🦁',
        title: 'Nairobi Ulusal Parkı',
        description:
            'Aslanlar şehrin hemen yanında yaşar. Arkada gökdelenler görünür!',
      ),
      CultureCard(
        emoji: '🦒',
        title: 'Zürafa Merkezi',
        description: 'Burada zürafaları elinle besleyebilirsin.',
      ),
      CultureCard(
        emoji: '🐘',
        title: 'Fil Yetimhanesi',
        description: 'Annesini kaybeden yavru fillere burada sevgiyle bakılır.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🌽',
        title: 'Ugali',
        description:
            'Mısır unundan yapılan yumuşak bir yemek. Sebzeyle birlikte yenir.',
      ),
      CultureCard(
        emoji: '📿',
        title: 'Masai boncukları',
        description:
            'Masai kadınları rengârenk boncuklardan takılar yapar. Renklerin anlamı vardır.',
      ),
      CultureCard(
        emoji: '👗',
        title: 'Kanga',
        description: 'Üzerinde desenler ve atasözleri olan renkli kumaş.',
      ),
      CultureCard(
        emoji: '🏃',
        title: 'Koşucular',
        description:
            'Kenyalı sporcular uzun mesafe koşularında çok başarılıdır.',
      ),
    ],
    funFacts: [
      '"Nairobi" adı Masai dilinde "serin su" anlamına gelen bir sözden gelir.',
      '"Safari", Svahili dilinde "yolculuk" demektir.',
      'Zürafa, dünyanın en uzun boylu hayvanıdır.',
      "Ekvator çizgisi Kenya'nın içinden geçer.",
    ],
    phrases: [
      Phrase(
        text: 'Jambo!',
        meaning: 'Merhaba! (cambo)',
        languageCode: 'sw-KE',
      ),
      Phrase(
        text: 'Asante',
        meaning: 'Teşekkürler (asante)',
        languageCode: 'sw-KE',
      ),
      Phrase(
        text: 'Hakuna matata',
        meaning: 'Sorun yok! (hakuna matata)',
        languageCode: 'sw-KE',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Dünyanın en uzun boylu hayvanı hangisidir?',
        options: [
          'Zürafa',
          'Aslan',
          'Zebra',
        ],
        correctIndex: 0,
        explanation: 'Zürafanın boyu 5 metreyi geçebilir.',
      ),
      QuizQuestion(
        question: '"Safari" ne demektir?',
        options: [
          'Yemek',
          'Yolculuk',
          'Uyku',
        ],
        correctIndex: 1,
        explanation: 'Bu söz Svahili dilinden dünyaya yayıldı.',
      ),
      QuizQuestion(
        question: 'Kenya hangi kıtadadır?',
        options: [
          'Avrupa',
          'Asya',
          'Afrika',
        ],
        correctIndex: 2,
        explanation: "Kenya, Afrika'nın doğusundadır.",
      ),
      QuizQuestion(
        question: "Fil Yetimhanesi'nde kimlere bakılır?",
        options: [
          'Yavru fillere',
          'Penguenlere',
          'Balıklara',
        ],
        correctIndex: 0,
        explanation: 'Yavru filler büyüyünce doğaya döner.',
      ),
      QuizQuestion(
        question: 'Kanga nedir?',
        options: [
          'Bir çalgı',
          'Renkli bir kumaş',
          'Bir kuş',
        ],
        correctIndex: 1,
        explanation: 'Kanganın üzerinde çoğu zaman bir atasözü yazar.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'agra',
    city: 'Agra',
    country: 'Hindistan',
    flagEmoji: '🇮🇳',
    region: StopRegion.dunya,
    location: LatLng(27.1767, 78.0081),
    tagline: "Bembeyaz Tac Mahal'i gün doğarken izleyelim!",
    imagePath: 'assets/images/cities/agra.jpeg',
    games: [
      GameType.quiz,
      GameType.memory,
      GameType.flagMatch,
      GameType.weather,
    ],
    landmarks: [
      CultureCard(
        emoji: '🕌',
        title: 'Tac Mahal',
        description:
            'Beyaz mermerden dev bir anıt mezar. Şah Cihan, eşi Mümtaz Mahal için yaptırdı.',
      ),
      CultureCard(
        emoji: '🏰',
        title: 'Agra Kalesi',
        description:
            'Kırmızı taştan yapılmış güçlü bir kale. İçinde saraylar vardır.',
      ),
      CultureCard(
        emoji: '🏛️',
        title: 'Fetihpur Sikri',
        description:
            "Agra'nın yakınında, Ekber Şah'ın kurduğu kızıl taşlı eski şehir.",
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🍬',
        title: 'Petha',
        description: 'Kış kabağından yapılan, yarı saydam bir şekerleme.',
      ),
      CultureCard(
        emoji: '👗',
        title: 'Sari',
        description:
            'Metrelerce uzunlukta tek bir kumaş. Vücuda zarifçe sarılarak giyilir.',
      ),
      CultureCard(
        emoji: '🦚',
        title: 'Tavus kuşu',
        description: "Hindistan'ın ulusal kuşu. Kuyruğunu yelpaze gibi açar.",
      ),
      CultureCard(
        emoji: '🎨',
        title: 'Holi Bayramı',
        description:
            'Baharın gelişi renkli tozlarla kutlanır. Herkes rengârenk olur!',
      ),
    ],
    funFacts: [
      "Tac Mahal'in rengi gün içinde pembe, beyaz ve altın gibi görünür.",
      "Tac Mahal'in yapımında yaklaşık 20 bin kişi çalıştı.",
      'Bugün kullandığımız "sıfır" rakamı Hindistan\'da gelişti.',
      "Satrancın atası olan oyun da Hindistan'da doğdu.",
    ],
    phrases: [
      Phrase(
        text: 'नमस्ते',
        meaning: 'Merhaba (namaste)',
        languageCode: 'hi-IN',
      ),
      Phrase(
        text: 'धन्यवाद',
        meaning: 'Teşekkürler (danyavad)',
        languageCode: 'hi-IN',
      ),
      Phrase(
        text: 'शाबाश!',
        meaning: 'Aferin! (şabaş)',
        languageCode: 'hi-IN',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Tac Mahal hangi taştan yapılmıştır?',
        options: [
          'Beyaz mermerden',
          'Buzdan',
          'Siyah kömürden',
        ],
        correctIndex: 0,
        explanation: 'Mermerin üzerinde renkli taş süslemeler vardır.',
      ),
      QuizQuestion(
        question: "Hindistan'ın ulusal kuşu hangisidir?",
        options: [
          'Penguen',
          'Tavus kuşu',
          'Martı',
        ],
        correctIndex: 1,
        explanation: 'Erkek tavus kuşunun kuyruğu çok gösterişlidir.',
      ),
      QuizQuestion(
        question: "Holi Bayramı'nda ne kullanılır?",
        options: [
          'Kar',
          'Yapraklar',
          'Renkli tozlar',
        ],
        correctIndex: 2,
        explanation: 'Holi, baharın gelişini kutlar.',
      ),
      QuizQuestion(
        question: 'Sari nedir?',
        options: [
          'Uzun bir kumaş giysi',
          'Bir tatlı',
          'Bir oyun',
        ],
        correctIndex: 0,
        explanation: 'Sari vücuda sarılarak giyilir.',
      ),
      QuizQuestion(
        question: 'Satrancın atası hangi ülkede doğdu?',
        options: [
          'Brezilya',
          'Hindistan',
          'Kanada',
        ],
        correctIndex: 1,
        explanation: 'Eski oyunun adı "çaturanga"ydı.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'pekin',
    city: 'Pekin',
    country: 'Çin',
    flagEmoji: '🇨🇳',
    region: StopRegion.dunya,
    location: LatLng(39.9042, 116.4074),
    tagline: "Çin Seddi'nin üzerinde dev bir yürüyüşe çıkalım!",
    imagePath: 'assets/images/cities/pekin.jpeg',
    games: [
      GameType.wordBuilder,
      GameType.cloudPainting,
      GameType.quiz,
    ],
    landmarks: [
      CultureCard(
        emoji: '🏯',
        title: 'Yasak Şehir',
        description:
            'İmparatorların yaşadığı dev saray. Bugün herkesin gezebildiği bir müze.',
      ),
      CultureCard(
        emoji: '🏔️',
        title: 'Çin Seddi',
        description:
            'Dağların üzerinden yılan gibi kıvrılan çok uzun bir duvar.',
      ),
      CultureCard(
        emoji: '🏛️',
        title: 'Cennet Tapınağı',
        description:
            'Mavi çatılı yuvarlak yapısı çivi kullanılmadan kurulmuştur.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🥟',
        title: 'Çin mantısı',
        description: 'Adı "ciaozi"dir. Aileler bayramda birlikte hazırlar.',
      ),
      CultureCard(
        emoji: '🐼',
        title: 'Dev panda',
        description: 'Günün büyük bölümünü bambu yiyerek geçirir.',
      ),
      CultureCard(
        emoji: '🏮',
        title: 'Kırmızı fener',
        description:
            "Çin'de kırmızı, mutluluk rengidir. Bayramlarda fenerler asılır.",
      ),
      CultureCard(
        emoji: '🖌️',
        title: 'Güzel yazı',
        description: 'Çince karakterler fırça ve mürekkeple özenle yazılır.',
      ),
    ],
    funFacts: [
      "Çin Seddi'nin bütün parçaları toplam 20 bin kilometreden uzundur.",
      "Kâğıt ve pusula Çin'de icat edildi.",
      "Pekin hem Yaz hem Kış Olimpiyatları'na ev sahipliği yapan ilk şehirdir.",
      "Çin'de her yıl bir hayvanın adını taşır: tavşan, ejderha, at...",
    ],
    phrases: [
      Phrase(
        text: '你好',
        meaning: 'Merhaba (ni hao)',
        languageCode: 'zh-CN',
      ),
      Phrase(
        text: '谢谢',
        meaning: 'Teşekkürler (şie şie)',
        languageCode: 'zh-CN',
      ),
      Phrase(
        text: '加油!',
        meaning: 'Haydi, başarabilirsin! (ciya yo)',
        languageCode: 'zh-CN',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Pandalar en çok ne yer?',
        options: [
          'Bambu',
          'Balık',
          'Peynir',
        ],
        correctIndex: 0,
        explanation: 'Bir panda günde onlarca kilo bambu yiyebilir.',
      ),
      QuizQuestion(
        question: 'Çin Seddi nedir?',
        options: [
          'Bir nehir',
          'Çok uzun bir duvar',
          'Bir gemi',
        ],
        correctIndex: 1,
        explanation: 'Ülkeyi korumak için yüzyıllar boyunca yapıldı.',
      ),
      QuizQuestion(
        question: "Hangisi Çin'de icat edildi?",
        options: [
          'Pizza',
          'Televizyon',
          'Kâğıt',
        ],
        correctIndex: 2,
        explanation: "Kâğıt yaklaşık 2000 yıl önce Çin'de yapıldı.",
      ),
      QuizQuestion(
        question: "Çin'de hangi renk mutluluğu anlatır?",
        options: [
          'Kırmızı',
          'Gri',
          'Kahverengi',
        ],
        correctIndex: 0,
        explanation: 'Bu yüzden bayramda her yer kırmızıyla süslenir.',
      ),
      QuizQuestion(
        question: "Yasak Şehir'de eskiden kimler yaşardı?",
        options: [
          'Denizciler',
          'İmparatorlar',
          'Pandalar',
        ],
        correctIndex: 1,
        explanation: 'Bugün burası büyük bir müzedir.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'tokyo',
    city: 'Tokyo',
    country: 'Japonya',
    flagEmoji: '🇯🇵',
    region: StopRegion.dunya,
    location: LatLng(35.6762, 139.6503),
    tagline: 'Işıl ışıl caddelerden kiraz çiçekli parklara gidelim!',
    imagePath: 'assets/images/cities/tokyo.jpeg',
    games: [
      GameType.quiz,
      GameType.skyMath,
      GameType.memory,
      GameType.flagMatch,
    ],
    landmarks: [
      CultureCard(
        emoji: '🗼',
        title: 'Tokyo Kulesi',
        description: 'Kırmızı beyaz bir kule. 333 metre yüksekliğindedir.',
      ),
      CultureCard(
        emoji: '🏮',
        title: 'Sensoji Tapınağı',
        description:
            "Kapısında dev bir kırmızı fener asılıdır. Tokyo'nun en eski tapınağıdır.",
      ),
      CultureCard(
        emoji: '🚦',
        title: 'Şibuya Kavşağı',
        description: 'Yeşil yanınca yüzlerce kişi aynı anda karşıya geçer.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🍣',
        title: 'Suşi',
        description:
            'Pirinç ve genellikle balıkla yapılır. Çubukla ya da elle yenir.',
      ),
      CultureCard(
        emoji: '👘',
        title: 'Kimono',
        description:
            'Geniş kollu, kuşaklı geleneksel giysi. Özel günlerde giyilir.',
      ),
      CultureCard(
        emoji: '🌸',
        title: 'Kiraz çiçekleri',
        description: 'Baharda insanlar pembe ağaçların altında piknik yapar.',
      ),
      CultureCard(
        emoji: '🐕',
        title: 'Haçiko',
        description:
            'Sahibini istasyonda yıllarca bekleyen sadık köpek. Bugün heykeli vardır.',
      ),
    ],
    funFacts: [
      "Japonya'nın hızlı trenleri saatte 320 kilometreye ulaşabilir.",
      "Tokyo'nun eski adı Edo'ydu.",
      "Japonya'nın en yüksek dağı Fuji'dir. Açık havada Tokyo'dan görünür.",
      "Japonya'da öğrenciler sınıflarını kendileri temizler.",
    ],
    phrases: [
      Phrase(
        text: 'こんにちは',
        meaning: 'Merhaba (konniçiva)',
        languageCode: 'ja-JP',
      ),
      Phrase(
        text: 'ありがとう',
        meaning: 'Teşekkürler (arigato)',
        languageCode: 'ja-JP',
      ),
      Phrase(
        text: 'すごい!',
        meaning: 'Harika! (sugoy)',
        languageCode: 'ja-JP',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Haçiko nasıl bir köpekti?',
        options: [
          'Sadık',
          'Tembel',
          'Yaramaz',
        ],
        correctIndex: 0,
        explanation: 'Sahibini neredeyse on yıl boyunca bekledi.',
      ),
      QuizQuestion(
        question: "Japonya'nın en yüksek dağı hangisidir?",
        options: [
          'Ağrı Dağı',
          'Fuji Dağı',
          'Everest',
        ],
        correctIndex: 1,
        explanation: "Fuji'nin yüksekliği 3776 metredir.",
      ),
      QuizQuestion(
        question: "Tokyo'nun eski adı neydi?",
        options: [
          'Roma',
          'Kyoto',
          'Edo',
        ],
        correctIndex: 2,
        explanation: "Şehir 1868'de Tokyo adını aldı.",
      ),
      QuizQuestion(
        question: 'Kimono nedir?',
        options: [
          'Geleneksel bir giysi',
          'Bir tren',
          'Bir tatlı',
        ],
        correctIndex: 0,
        explanation: 'Kimononun beline "obi" denen kuşak bağlanır.',
      ),
      QuizQuestion(
        question: "Japonya'da baharda hangi ağaçlar çiçek açınca kutlanır?",
        options: [
          'Çam',
          'Kiraz',
          'Palmiye',
        ],
        correctIndex: 1,
        explanation: 'Japonlar kiraz çiçeğine "sakura" der.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'sidney',
    city: 'Sidney',
    country: 'Avustralya',
    flagEmoji: '🇦🇺',
    region: StopRegion.dunya,
    location: LatLng(-33.8688, 151.2093),
    tagline: 'Kangurular ülkesinde dalgalarla yarışalım!',
    imagePath: 'assets/images/cities/sidney.jpeg',
    games: [
      GameType.quiz,
      GameType.weather,
      GameType.wordBuilder,
      GameType.cloudPainting,
    ],
    landmarks: [
      CultureCard(
        emoji: '🎭',
        title: 'Sidney Opera Binası',
        description:
            'Çatısı yelkenlere benzer. İçinde konserler ve gösteriler olur.',
      ),
      CultureCard(
        emoji: '🌉',
        title: 'Liman Köprüsü',
        description: 'Şekli yüzünden ona "elbise askısı" derler!',
      ),
      CultureCard(
        emoji: '🏖️',
        title: 'Bondi Plajı',
        description: 'Altın renkli kumları ve büyük dalgalarıyla ünlüdür.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🦘',
        title: 'Kanguru',
        description: 'Zıplayarak gezer. Yavrusunu karnındaki kesede taşır.',
      ),
      CultureCard(
        emoji: '🐨',
        title: 'Koala',
        description: 'Okaliptüs yaprağı yer ve günün çoğunda uyur.',
      ),
      CultureCard(
        emoji: '🏄',
        title: 'Sörf',
        description:
            'Bir tahtanın üzerinde dalgalarda kaymak. Burada çok sevilir.',
      ),
      CultureCard(
        emoji: '🎵',
        title: 'Didgeridoo',
        description:
            'Aborjin halklarının çaldığı, uzun ağaç borudan yapılan çalgı.',
      ),
    ],
    funFacts: [
      "Biz kışı yaşarken Avustralya'da yaz olur. Orada yılbaşı yaz mevsimindedir!",
      "Avustralya'nın başkenti Sidney değil, Kanberra'dır.",
      "Opera Binası'nın çatısında bir milyondan fazla seramik karo vardır.",
      "Aborjin halkları on binlerce yıldır Avustralya'da yaşar.",
    ],
    phrases: [
      Phrase(
        text: "G'day!",
        meaning: 'Merhaba! (gıdey)',
        languageCode: 'en-AU',
      ),
      Phrase(
        text: 'Thank you',
        meaning: 'Teşekkür ederim (tenk yu)',
        languageCode: 'en-AU',
      ),
      Phrase(
        text: 'No worries!',
        meaning: 'Sorun değil! (no voriz)',
        languageCode: 'en-AU',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Kanguru yavrusunu nerede taşır?',
        options: [
          'Sırtında',
          'Karnındaki kesede',
          'Kuyruğunda',
        ],
        correctIndex: 1,
        explanation: 'Yavru kanguru doğduğunda bir fasulye kadar küçüktür.',
      ),
      QuizQuestion(
        question: 'Koalalar ne yer?',
        options: [
          'Okaliptüs yaprağı',
          'Balık',
          'Ekmek',
        ],
        correctIndex: 0,
        explanation: 'Koalalar suyun çoğunu da yapraklardan alır.',
      ),
      QuizQuestion(
        question: "Sidney'de aralık ayında hangi mevsim yaşanır?",
        options: [
          'Kış',
          'Sonbahar',
          'Yaz',
        ],
        correctIndex: 2,
        explanation: 'Dünyanın güney yarısında mevsimler bizimkinin tersidir.',
      ),
      QuizQuestion(
        question: "Avustralya'nın başkenti neresidir?",
        options: [
          'Kanberra',
          'Sidney',
          'Melbourne',
        ],
        correctIndex: 0,
        explanation: "Sidney en ünlü şehirdir ama başkent Kanberra'dır.",
      ),
      QuizQuestion(
        question: "Opera Binası'nın çatısı neye benzer?",
        options: [
          'Şapkaya',
          'Yelkenlere',
          'Mantara',
        ],
        correctIndex: 1,
        explanation: 'Bina, limanda deniz kıyısında durur.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'newyork',
    city: 'New York',
    country: 'Amerika Birleşik Devletleri',
    flagEmoji: '🇺🇸',
    region: StopRegion.dunya,
    location: LatLng(40.7128, -74.0060),
    tagline: 'Gökdelenlerin arasında sarı taksiye atlayalım!',
    imagePath: 'assets/images/cities/newyork.jpeg',
    games: [
      GameType.quiz,
      GameType.skyMath,
      GameType.memory,
    ],
    landmarks: [
      CultureCard(
        emoji: '🗽',
        title: 'Özgürlük Heykeli',
        description:
            "Elinde meşale tutan dev heykel. Fransa'dan gelen bir hediyedir.",
      ),
      CultureCard(
        emoji: '🌳',
        title: 'Central Park',
        description: 'Gökdelenlerin ortasında kocaman yeşil bir park.',
      ),
      CultureCard(
        emoji: '🏙️',
        title: 'Empire State Binası',
        description: "102 katlı ünlü bir gökdelen. 1931'de açıldı.",
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🚕',
        title: 'Sarı taksi',
        description: 'New York sokakları sarı taksilerle doludur.',
      ),
      CultureCard(
        emoji: '🌭',
        title: 'Sosisli sandviç',
        description: 'Sokak tezgâhlarında satılan hızlı bir atıştırmalık.',
      ),
      CultureCard(
        emoji: '🎭',
        title: 'Broadway',
        description: 'Müzikli tiyatro oyunlarıyla ünlü cadde.',
      ),
      CultureCard(
        emoji: '⚾',
        title: 'Beyzbol',
        description: 'Sopa ve topla oynanan, çok sevilen bir spor.',
      ),
    ],
    funFacts: [
      'Özgürlük Heykeli eskiden bakır rengindeydi. Zamanla yeşile döndü.',
      "New York'ta yüzlerce farklı dil konuşulur.",
      "New York metrosunda 400'den fazla istasyon vardır.",
      "Empire State Binası'na her yıl yaklaşık 20 kez yıldırım düşer. Bina bundan zarar görmez.",
    ],
    phrases: [
      Phrase(
        text: 'Hi!',
        meaning: 'Selam! (hay)',
        languageCode: 'en-US',
      ),
      Phrase(
        text: 'Thank you',
        meaning: 'Teşekkür ederim (tenk yu)',
        languageCode: 'en-US',
      ),
      Phrase(
        text: 'Awesome!',
        meaning: 'Müthiş! (osım)',
        languageCode: 'en-US',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Özgürlük Heykeli elinde ne tutar?',
        options: [
          'Şemsiye',
          'Meşale',
          'Balon',
        ],
        correctIndex: 1,
        explanation: 'Öbür elinde de bir levha tutar.',
      ),
      QuizQuestion(
        question: "Özgürlük Heykeli'ni hangi ülke hediye etti?",
        options: [
          'Fransa',
          'Japonya',
          'Mısır',
        ],
        correctIndex: 0,
        explanation: 'Heykel parçalar hâlinde gemiyle geldi.',
      ),
      QuizQuestion(
        question: "New York'un ünlü taksileri ne renktir?",
        options: [
          'Mavi',
          'Pembe',
          'Sarı',
        ],
        correctIndex: 2,
        explanation: 'Sarı renk uzaktan kolayca fark edilir.',
      ),
      QuizQuestion(
        question: 'Central Park nedir?',
        options: [
          'Büyük bir park',
          'Bir gökdelen',
          'Bir metro',
        ],
        correctIndex: 0,
        explanation: 'Parkta göller, köprüler ve sincaplar vardır.',
      ),
      QuizQuestion(
        question: 'Çok yüksek binalara ne denir?',
        options: [
          'Kulübe',
          'Gökdelen',
          'Çadır',
        ],
        correctIndex: 1,
        explanation: 'New York gökdelenleriyle ünlüdür.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'rio',
    city: 'Rio de Janeiro',
    country: 'Brezilya',
    flagEmoji: '🇧🇷',
    region: StopRegion.dunya,
    location: LatLng(-22.9068, -43.1729),
    tagline: 'Samba ritmiyle dans etmeye var mısın?',
    imagePath: 'assets/images/cities/rio.jpeg',
    games: [
      GameType.quiz,
      GameType.flagMatch,
      GameType.weather,
      GameType.wordBuilder,
    ],
    landmarks: [
      CultureCard(
        emoji: '⛰️',
        title: 'Kurtarıcı İsa Heykeli',
        description:
            'Dağın tepesinde kollarını açmış dev bir heykel. 30 metre boyundadır.',
      ),
      CultureCard(
        emoji: '🚠',
        title: 'Şeker Somunu Dağı',
        description:
            'Denizin kıyısında yükselen kaya. Tepesine teleferikle çıkılır.',
      ),
      CultureCard(
        emoji: '🏖️',
        title: 'Kopakabana Plajı',
        description:
            '4 kilometrelik kumsal. Kaldırımında dalga desenleri vardır.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🥁',
        title: 'Samba',
        description:
            'Davullarla çalınan hızlı ve neşeli müzik. Dansı da çok ünlüdür.',
      ),
      CultureCard(
        emoji: '🎉',
        title: 'Karnaval',
        description:
            'Her yıl renkli kostümler ve süslü araçlarla geçit yapılır.',
      ),
      CultureCard(
        emoji: '🍫',
        title: 'Brigadeiro',
        description:
            'Çikolatalı, yumuşak minik toplar. Doğum günlerinin yıldızıdır.',
      ),
      CultureCard(
        emoji: '🦜',
        title: 'Papağanlar',
        description: "Brezilya'nın ormanlarında rengârenk papağanlar yaşar.",
      ),
    ],
    funFacts: [
      "Brezilya'da Portekizce konuşulur.",
      "Brezilya, Güney Amerika'nın en büyük ülkesidir.",
      "Rio'nun içinde Tijuca adında kocaman bir orman vardır.",
      "Amazon, dünyanın en büyük yağmur ormanıdır. Büyük bölümü Brezilya'dadır.",
    ],
    phrases: [
      Phrase(
        text: 'Olá!',
        meaning: 'Merhaba! (ola)',
        languageCode: 'pt-BR',
      ),
      Phrase(
        text: 'Obrigado!',
        meaning: 'Teşekkürler! (obrigadu) Kızlar "obrigada" der.',
        languageCode: 'pt-BR',
      ),
      Phrase(
        text: 'Legal!',
        meaning: 'Harika! (legau)',
        languageCode: 'pt-BR',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: "Brezilya'da hangi dil konuşulur?",
        options: [
          'İspanyolca',
          'İngilizce',
          'Portekizce',
        ],
        correctIndex: 2,
        explanation: "Portekizce, Brezilya'nın resmî dilidir.",
      ),
      QuizQuestion(
        question: "Şeker Somunu Dağı'na neyle çıkılır?",
        options: [
          'Teleferikle',
          'Denizaltıyla',
          'Trenle',
        ],
        correctIndex: 0,
        explanation: "Teleferik 1912'den beri çalışıyor.",
      ),
      QuizQuestion(
        question: 'Rio hangi eğlencesiyle ünlüdür?',
        options: [
          'Kar festivali',
          'Karnaval',
          'Uçurtma yarışı',
        ],
        correctIndex: 1,
        explanation: 'Karnavalda samba okulları gösteri yapar.',
      ),
      QuizQuestion(
        question: 'Dünyanın en büyük yağmur ormanı hangisidir?',
        options: [
          'Belgrad Ormanı',
          'Kara Orman',
          'Amazon',
        ],
        correctIndex: 2,
        explanation: "Amazon'da milyonlarca çeşit canlı yaşar.",
      ),
      QuizQuestion(
        question: 'Brigadeiro nedir?',
        options: [
          'Çikolatalı tatlı',
          'Futbol topu',
          'Müzik aleti',
        ],
        correctIndex: 0,
        explanation: 'Brezilyalı çocuklar onu doğum günlerinde yer.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'machupicchu',
    city: 'Machu Picchu',
    country: 'Peru',
    flagEmoji: '🇵🇪',
    region: StopRegion.dunya,
    location: LatLng(-13.1631, -72.5450),
    tagline: 'Bulutların arasındaki İnka şehrini keşfedelim!',
    imagePath: 'assets/images/cities/machupicchu.jpeg',
    games: [
      GameType.cloudPainting,
      GameType.quiz,
      GameType.skyMath,
    ],
    landmarks: [
      CultureCard(
        emoji: '☀️',
        title: 'Güneş Tapınağı',
        description:
            'Yuvarlak duvarlı taş yapı. Güneş ışığı penceresinden özel günlerde tam içeri girer.',
      ),
      CultureCard(
        emoji: '⛰️',
        title: 'Tarım terasları',
        description:
            'Dağın yamacına yapılmış dev basamaklar. İnkalar burada mısır yetiştirirdi.',
      ),
      CultureCard(
        emoji: '🗿',
        title: 'İntihuatana Taşı',
        description: 'Güneşi izlemek için kullanıldığı düşünülen oyma bir taş.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🦙',
        title: 'Lama',
        description:
            "Yumuşak tüylü, sakin bir hayvan. And Dağları'nda yük taşır.",
      ),
      CultureCard(
        emoji: '🥔',
        title: 'Patates',
        description:
            "Patatesin ana vatanı And Dağları'dır. Peru'da binlerce çeşidi vardır!",
      ),
      CultureCard(
        emoji: '👒',
        title: 'Renkli dokumalar',
        description:
            'Yünler bitkilerle boyanır. Şapkalar ve şallar rengârenk dokunur.',
      ),
      CultureCard(
        emoji: '🎶',
        title: 'Pan flüt',
        description:
            'Yan yana dizilmiş kamışlardan yapılır. Sesi rüzgâr gibidir.',
      ),
    ],
    funFacts: [
      'Machu Picchu yaklaşık 2400 metre yüksektedir.',
      'Şehir, 550 yıldan uzun zaman önce İnkalar tarafından kuruldu.',
      'İnkalar taşları harç kullanmadan, yapboz gibi birleştirdi.',
      '"Machu Picchu", Keçuva dilinde "yaşlı dağ" demektir.',
    ],
    phrases: [
      Phrase(
        text: '¡Hola!',
        meaning: 'Merhaba! (ola)',
        languageCode: 'es-ES',
      ),
      Phrase(
        text: 'Gracias',
        meaning: 'Teşekkürler (grasyas)',
        languageCode: 'es-ES',
      ),
      Phrase(
        text: '¡Qué bonito!',
        meaning: 'Ne güzel! (ke bonito)',
        languageCode: 'es-ES',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: "Machu Picchu'yu kimler kurdu?",
        options: [
          'Romalılar',
          'İnkalar',
          'Vikingler',
        ],
        correctIndex: 1,
        explanation: "İnkalar, Güney Amerika'da büyük bir devlet kurmuştu.",
      ),
      QuizQuestion(
        question: 'Patatesin ana vatanı neresidir?',
        options: [
          'And Dağları',
          'Kuzey Kutbu',
          'Sahra Çölü',
        ],
        correctIndex: 0,
        explanation: 'Patates oradan bütün dünyaya yayıldı.',
      ),
      QuizQuestion(
        question:
            "And Dağları'nda yük taşıyan yumuşak tüylü hayvan hangisidir?",
        options: [
          'Fil',
          'Deve',
          'Lama',
        ],
        correctIndex: 2,
        explanation: 'Lama, devenin uzak bir akrabasıdır.',
      ),
      QuizQuestion(
        question: 'İnkalar teraslarda ne yapardı?',
        options: [
          'Tarım',
          'Araba yarışı',
          'Sörf',
        ],
        correctIndex: 0,
        explanation: 'Teraslar toprağın kaymasını da önlerdi.',
      ),
      QuizQuestion(
        question: 'Machu Picchu hangi ülkededir?',
        options: [
          'Mısır',
          'Peru',
          'Japonya',
        ],
        correctIndex: 1,
        explanation: "Peru, Güney Amerika'nın batısındadır.",
      ),
    ],
  ),
];
