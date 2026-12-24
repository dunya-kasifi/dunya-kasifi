import 'package:latlong2/latlong.dart';

import '../models/explorer_stop.dart';

/// Türkiye durakları, seyahat sırasıyla.
const List<ExplorerStop> turkiyeStops = [
  ExplorerStop(
    id: 'istanbul',
    city: 'İstanbul',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(41.0082, 28.9784),
    tagline: 'İki kıtanın buluştuğu şehirde vapura binelim!',
    imagePath: 'assets/images/cities/istanbul.jpeg',
    games: [
      GameType.quiz,
      GameType.skyMath,
      GameType.memory,
    ],
    landmarks: [
      CultureCard(
        emoji: '🕌',
        title: 'Ayasofya',
        description:
            'Yaklaşık 1500 yaşında, kocaman kubbeli bir yapı. Kubbesi gökyüzü gibi yüksek görünür.',
      ),
      CultureCard(
        emoji: '🗼',
        title: 'Galata Kulesi',
        description:
            'Taştan yapılmış yuvarlak bir kule. Tepesinden bütün İstanbul görünür.',
      ),
      CultureCard(
        emoji: '🌊',
        title: 'Kız Kulesi',
        description:
            'Denizin içinde, küçücük bir adada durur. Ona tekneyle gidilir.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🥯',
        title: 'Simit',
        description:
            'Üzeri susamlı, halka şeklinde, çıtır çıtır bir ekmek. Yanına çay çok yakışır.',
      ),
      CultureCard(
        emoji: '⛴️',
        title: 'Vapur',
        description:
            'İnsanları bir kıtadan öbürüne taşıyan gemi. Martılar da ona eşlik eder.',
      ),
      CultureCard(
        emoji: '🐈',
        title: 'Sokak kedileri',
        description:
            "İstanbul'da pek çok kedi yaşar. İnsanlar onlara mama ve su verir.",
      ),
      CultureCard(
        emoji: '🐟',
        title: 'Balık ekmek',
        description:
            'Izgara balık, ekmeğin arasına konur. Deniz kenarında yemek çok keyiflidir.',
      ),
    ],
    funFacts: [
      "İstanbul'un bir yarısı Avrupa'da, bir yarısı Asya'dadır.",
      "İstanbul Boğazı, Karadeniz'i Marmara Denizi'ne bağlar.",
      "Kapalıçarşı'nın içinde binlerce dükkân vardır.",
      "Karaköy'deki Tünel 1875'te açıldı. Dünyanın en eski yer altı trenlerinden biridir.",
    ],
    phrases: [
      Phrase(
        text: "N'aber?",
        meaning: 'Ne haber, nasılsın?',
      ),
      Phrase(
        text: 'Eyvallah!',
        meaning: 'Teşekkür ederim, sağ ol!',
      ),
      Phrase(
        text: 'Kolay gelsin!',
        meaning: 'Çalışan birine söylenen güzel bir dilek',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'İstanbul hangi iki kıtanın üzerindedir?',
        options: [
          'Avrupa ve Asya',
          'Asya ve Afrika',
          'Avrupa ve Amerika',
        ],
        correctIndex: 0,
        explanation: "İstanbul Boğazı, Avrupa ile Asya'yı birbirinden ayırır.",
      ),
      QuizQuestion(
        question: 'Kız Kulesi nerededir?',
        options: [
          'Bir dağın tepesinde',
          'Denizin içinde',
          'Ormanın ortasında',
        ],
        correctIndex: 1,
        explanation: 'Kız Kulesi, denizin içindeki küçük bir adada durur.',
      ),
      QuizQuestion(
        question: 'Simidin üzerinde ne vardır?',
        options: [
          'Fındık',
          'Üzüm',
          'Susam',
        ],
        correctIndex: 2,
        explanation: 'Minik susamlar simide güzel bir tat verir.',
      ),
      QuizQuestion(
        question: 'İki yakayı birbirine bağlayan deniz taşıtı hangisidir?',
        options: [
          'Vapur',
          'Kamyon',
          'Bisiklet',
        ],
        correctIndex: 0,
        explanation: 'Vapurlar her gün binlerce insanı karşıya taşır.',
      ),
      QuizQuestion(
        question: 'İçinde binlerce dükkân olan tarihi çarşının adı nedir?',
        options: [
          'Galata Kulesi',
          'Ayasofya',
          'Kapalıçarşı',
        ],
        correctIndex: 2,
        explanation:
            'Kapalıçarşı, dünyanın en eski kapalı çarşılarından biridir.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'izmir',
    city: 'İzmir',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(38.4192, 27.1287),
    tagline: "Ege'nin incisinde flamingolara el sallayalım!",
    imagePath: 'assets/images/cities/izmir.jpeg',
    games: [
      GameType.quiz,
      GameType.flagMatch,
      GameType.weather,
      GameType.wordBuilder,
    ],
    landmarks: [
      CultureCard(
        emoji: '🕰️',
        title: 'Saat Kulesi',
        description:
            "Konak Meydanı'nda durur. 1901 yılında yapılmıştır ve şehrin simgesidir.",
      ),
      CultureCard(
        emoji: '🏛️',
        title: 'Efes Antik Kenti',
        description:
            'Selçuk ilçesindedir. Binlerce yıl önce burada kocaman bir şehir vardı.',
      ),
      CultureCard(
        emoji: '🌅',
        title: 'Kordon',
        description:
            'Deniz kıyısında uzanan yürüyüş yolu. Gün batımı buradan çok güzel görünür.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🥐',
        title: 'Boyoz',
        description:
            'Kat kat, yuvarlak bir hamur işi. Kahvaltıda yumurtayla yenir.',
      ),
      CultureCard(
        emoji: '🥪',
        title: 'Kumru',
        description:
            'Özel ekmeğiyle yapılan bir sandviç. Adını kumru kuşundan alır.',
      ),
      CultureCard(
        emoji: '💃',
        title: 'Zeybek',
        description:
            'Kolların kartal kanadı gibi açıldığı ağır bir halk oyunu.',
      ),
      CultureCard(
        emoji: '🐦',
        title: 'Flamingolar',
        description:
            "Pembe tüylü, uzun bacaklı kuşlar. Gediz Deltası'nda binlercesi yaşar.",
      ),
    ],
    funFacts: [
      'Flamingolar yedikleri minik canlılar sayesinde pembe olur.',
      "Efes'teki Celsus Kütüphanesi'nde eskiden binlerce kitap vardı.",
      "İzmir'deki tarihi Asansör, alt sokaktan üst sokağa kolayca çıkmak için yapıldı.",
      "İzmir, Ege Denizi'nin kıyısındadır ve büyük bir limanı vardır.",
    ],
    phrases: [
      Phrase(
        text: 'Gevrek',
        meaning: "İzmir'de simide verilen ad",
      ),
      Phrase(
        text: 'Çiğdem',
        meaning: "İzmir'de ay çekirdeğine verilen ad",
      ),
      Phrase(
        text: 'Darı',
        meaning: "İzmir'de mısıra verilen ad",
      ),
    ],
    quiz: [
      QuizQuestion(
        question: "İzmir'in simgesi olan kule hangisidir?",
        options: [
          'Kız Kulesi',
          'Saat Kulesi',
          'Galata Kulesi',
        ],
        correctIndex: 1,
        explanation: "Saat Kulesi, Konak Meydanı'nın tam ortasındadır.",
      ),
      QuizQuestion(
        question: "Gediz Deltası'nda hangi pembe kuşlar yaşar?",
        options: [
          'Penguenler',
          'Papağanlar',
          'Flamingolar',
        ],
        correctIndex: 2,
        explanation: 'Flamingolar sığ sularda uzun bacaklarıyla yürür.',
      ),
      QuizQuestion(
        question: 'İzmir\'de "gevrek" ne demektir?',
        options: [
          'Simit',
          'Peynir',
          'Balık',
        ],
        correctIndex: 0,
        explanation: 'İzmirliler simide "gevrek" der.',
      ),
      QuizQuestion(
        question: 'İzmir hangi denizin kıyısındadır?',
        options: [
          'Karadeniz',
          'Ege Denizi',
          'Akdeniz',
        ],
        correctIndex: 1,
        explanation: "İzmir, Ege Bölgesi'nin en büyük şehridir.",
      ),
      QuizQuestion(
        question: 'Celsus Kütüphanesi hangi antik kenttedir?',
        options: [
          'Truva',
          'Göbeklitepe',
          'Efes',
        ],
        correctIndex: 2,
        explanation: "Efes, İzmir'in Selçuk ilçesindedir.",
      ),
    ],
  ),
  ExplorerStop(
    id: 'aydin',
    city: 'Aydın',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(37.8450, 27.8450),
    tagline: 'Tatlı incirlerin ve antik kentlerin diyarına hoş geldin!',
    imagePath: 'assets/images/cities/aydin.jpeg',
    games: [
      GameType.cloudPainting,
      GameType.quiz,
      GameType.skyMath,
    ],
    landmarks: [
      CultureCard(
        emoji: '🏛️',
        title: 'Apollon Tapınağı',
        description:
            "Didim'dedir. Dev sütunlarına bakınca kendini minicik hissedersin.",
      ),
      CultureCard(
        emoji: '🗿',
        title: 'Afrodisias',
        description:
            'Heykelleriyle ünlü antik bir kent. Eskiden burada usta heykeltıraşlar çalışırdı.',
      ),
      CultureCard(
        emoji: '🏰',
        title: 'Güvercinada Kalesi',
        description:
            "Kuşadası'nda, küçük bir adanın üzerindedir. Adaya yürüyerek geçilir.",
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🌳',
        title: 'İncir',
        description:
            'Aydın incirleriyle ünlüdür. İncir taze de yenir, kurutulmuş da.',
      ),
      CultureCard(
        emoji: '🍢',
        title: 'Çine köftesi',
        description: 'Çine ilçesinin ızgarada pişen küçük köfteleri.',
      ),
      CultureCard(
        emoji: '🕺',
        title: 'Efe kıyafeti',
        description: 'Zeybek oynayanlar işlemeli yelek ve renkli kuşak giyer.',
      ),
      CultureCard(
        emoji: '🌊',
        title: 'Akdeniz foku',
        description:
            'Çok az kalmış, utangaç bir deniz canlısı. Dilek Yarımadası kıyılarında yaşar.',
      ),
    ],
    funFacts: [
      'Türkiye, dünyada en çok incir yetiştiren ülkelerin başında gelir.',
      "Afrodisias, UNESCO Dünya Mirası Listesi'ndedir.",
      "Afrodisias'ın eski stadyumuna yaklaşık 30 bin kişi sığardı.",
      'Dilek Yarımadası bir millî parktır. Orada hayvanlar ve bitkiler korunur.',
    ],
    phrases: [
      Phrase(
        text: "N'apıyon?",
        meaning: 'Ne yapıyorsun?',
      ),
      Phrase(
        text: 'Hadi gari!',
        meaning: 'Hadi artık!',
      ),
      Phrase(
        text: 'Efe',
        meaning: "Ege'de cesur ve mert kişilere verilen ad",
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Aydın hangi meyvesiyle ünlüdür?',
        options: [
          'İncir',
          'Ananas',
          'Kivi',
        ],
        correctIndex: 0,
        explanation: "Aydın'ın sıcak yazları incir için çok uygundur.",
      ),
      QuizQuestion(
        question: 'Afrodisias neleriyle ünlüdür?',
        options: [
          'Uçaklarıyla',
          'Heykelleriyle',
          'Kar tepeleriyle',
        ],
        correctIndex: 1,
        explanation: 'Yakındaki mermer ocakları heykeltıraşlara taş sağlardı.',
      ),
      QuizQuestion(
        question: 'Apollon Tapınağı hangi ilçededir?',
        options: [
          'Çine',
          'Söke',
          'Didim',
        ],
        correctIndex: 2,
        explanation: "Tapınağın dev sütunları Didim'dedir.",
      ),
      QuizQuestion(
        question: 'Millî parklar ne işe yarar?',
        options: [
          'Doğayı korur',
          'Araba üretir',
          'Ekmek pişirir',
        ],
        correctIndex: 0,
        explanation: 'Millî parklarda bitkiler ve hayvanlar güvende yaşar.',
      ),
      QuizQuestion(
        question: 'Zeybek oynayanlar bellerine ne sarar?',
        options: [
          'Atkı',
          'Kuşak',
          'Şemsiye',
        ],
        correctIndex: 1,
        explanation: 'Renkli kuşak, efe kıyafetinin önemli bir parçasıdır.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'denizli',
    city: 'Denizli',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(37.7765, 29.0864),
    tagline: "Bembeyaz Pamukkale'de yalınayak yürüyelim!",
    imagePath: 'assets/images/cities/denizli.jpeg',
    games: [
      GameType.quiz,
      GameType.memory,
      GameType.flagMatch,
      GameType.weather,
    ],
    landmarks: [
      CultureCard(
        emoji: '🏔️',
        title: 'Pamukkale',
        description:
            'Pamuk gibi bembeyaz teraslar. İçlerinde ılık sular birikir.',
      ),
      CultureCard(
        emoji: '🏛️',
        title: 'Hierapolis',
        description:
            "Pamukkale'nin hemen üstündeki antik kent. Büyük bir tiyatrosu vardır.",
      ),
      CultureCard(
        emoji: '🏊',
        title: 'Antik Havuz',
        description:
            'Suyun içinde eski sütunlar yatar. Kleopatra Havuzu da denir.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🐓',
        title: 'Denizli horozu',
        description: 'Çok uzun öten ünlü bir horoz. Sesi uzaklardan duyulur.',
      ),
      CultureCard(
        emoji: '🍖',
        title: 'Denizli kebabı',
        description:
            'Fırında yavaş yavaş pişen kuzu eti. Eskiden beri elle yenir.',
      ),
      CultureCard(
        emoji: '👕',
        title: 'Buldan bezi',
        description: "Buldan'da dokunan ince ve yumuşak bir kumaş.",
      ),
      CultureCard(
        emoji: '🥜',
        title: 'Leblebi',
        description: 'Kavrulmuş nohuttan yapılan çıtır bir yemiş.',
      ),
    ],
    funFacts: [
      "Pamukkale'deki beyaz teraslar taştır. Pamuk değildir, kar da değildir!",
      'Yer altından gelen sıcak su, taşıdığı kireçle bu terasları oluşturur.',
      'Terasları korumak için üzerlerinde ayakkabıyla yürünmez.',
      'Denizli, havlu ve kumaş üretimiyle ünlüdür.',
    ],
    phrases: [
      Phrase(
        text: 'Nörüyon?',
        meaning: 'Ne yapıyorsun?',
      ),
      Phrase(
        text: 'Gelive!',
        meaning: 'Geliver, hadi gel!',
      ),
      Phrase(
        text: 'Bi bakıve!',
        meaning: 'Bir bakıver!',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: "Pamukkale'nin rengi nasıldır?",
        options: [
          'Beyaz',
          'Mor',
          'Siyah',
        ],
        correctIndex: 0,
        explanation: 'Suyun bıraktığı kireç, terasları beyaza boyar.',
      ),
      QuizQuestion(
        question: "Denizli'nin ünlü hayvanı hangisidir?",
        options: [
          'Zürafa',
          'Horoz',
          'Kanguru',
        ],
        correctIndex: 1,
        explanation: 'Denizli horozu uzun uzun ötmesiyle tanınır.',
      ),
      QuizQuestion(
        question: 'Pamukkale teraslarında nasıl yürünür?',
        options: [
          'Patenle',
          'Botla',
          'Yalınayak',
        ],
        correctIndex: 2,
        explanation: 'Ayakkabılar yumuşak taşlara zarar verebilir.',
      ),
      QuizQuestion(
        question: 'Leblebi neyden yapılır?',
        options: [
          'Nohuttan',
          'Pirinçten',
          'Elmadan',
        ],
        correctIndex: 0,
        explanation: 'Nohut kavrulunca çıtır çıtır leblebi olur.',
      ),
      QuizQuestion(
        question: 'Hierapolis nedir?',
        options: [
          'Bir uçak',
          'Bir tatlı',
          'Antik bir kent',
        ],
        correctIndex: 2,
        explanation: "Hierapolis, Pamukkale'nin hemen yanındadır.",
      ),
    ],
  ),
  ExplorerStop(
    id: 'ankara',
    city: 'Ankara',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(39.9334, 32.8597),
    tagline: "Türkiye'nin başkentini birlikte keşfedelim!",
    imagePath: 'assets/images/cities/ankara.jpeg',
    games: [
      GameType.wordBuilder,
      GameType.cloudPainting,
      GameType.quiz,
    ],
    landmarks: [
      CultureCard(
        emoji: '🏛️',
        title: 'Anıtkabir',
        description:
            "Mustafa Kemal Atatürk'ün anıt mezarı. Her yıl milyonlarca kişi ziyaret eder.",
      ),
      CultureCard(
        emoji: '🏰',
        title: 'Ankara Kalesi',
        description:
            'Yüksek bir tepede durur. Surlarından bütün şehir görünür.',
      ),
      CultureCard(
        emoji: '🏺',
        title: 'Anadolu Medeniyetleri Müzesi',
        description: 'Binlerce yıllık heykelleri ve çanakları görebilirsin.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🐐',
        title: 'Ankara keçisi',
        description:
            'Yumuşacık, parlak tüyleri vardır. Bu tüylere tiftik denir.',
      ),
      CultureCard(
        emoji: '🐱',
        title: 'Ankara kedisi',
        description:
            'Uzun tüylü, çoğu zaman bembeyaz bir kedi. Bazılarının iki gözü farklı renktedir.',
      ),
      CultureCard(
        emoji: '🍐',
        title: 'Ankara armudu',
        description: 'Kışın yenen sulu ve tatlı bir armut.',
      ),
      CultureCard(
        emoji: '🍪',
        title: 'Beypazarı kurusu',
        description:
            'Tereyağlı, çıtır çıtır bir kurabiye. Çok uzun süre bayatlamaz.',
      ),
    ],
    funFacts: [
      "Ankara, 13 Ekim 1923'te Türkiye'nin başkenti oldu.",
      "Türkiye Büyük Millet Meclisi 23 Nisan 1920'de Ankara'da açıldı.",
      "Atatürk 23 Nisan'ı çocuklara armağan etti.",
      "Ankara yakınındaki Gordion antik kenti, Kral Midas'ın şehriydi.",
    ],
    phrases: [
      Phrase(
        text: 'Gidek mi?',
        meaning: 'Gidelim mi?',
      ),
      Phrase(
        text: 'Bebe',
        meaning: "Ankara'da küçük çocuklara böyle denir",
      ),
      Phrase(
        text: 'Seğmen',
        meaning: "Ankara'nın geleneksel kıyafetli halk oyuncusu",
      ),
    ],
    quiz: [
      QuizQuestion(
        question: "Türkiye'nin başkenti neresidir?",
        options: [
          'İstanbul',
          'Ankara',
          'İzmir',
        ],
        correctIndex: 1,
        explanation: "Ankara 1923'ten beri başkenttir.",
      ),
      QuizQuestion(
        question: 'Anıtkabir kimin anıt mezarıdır?',
        options: [
          "Mustafa Kemal Atatürk'ün",
          "Mimar Sinan'ın",
          "Nasreddin Hoca'nın",
        ],
        correctIndex: 0,
        explanation: "Atatürk, Türkiye Cumhuriyeti'nin kurucusudur.",
      ),
      QuizQuestion(
        question: "23 Nisan'da hangi bayramı kutlarız?",
        options: [
          'Yılbaşını',
          "Cumhuriyet Bayramı'nı",
          "Ulusal Egemenlik ve Çocuk Bayramı'nı",
        ],
        correctIndex: 2,
        explanation:
            "Meclis 23 Nisan 1920'de açıldı. Bu gün çocukların bayramıdır.",
      ),
      QuizQuestion(
        question: 'Ankara keçisinin tüyüne ne denir?',
        options: [
          'Tiftik',
          'İpek',
          'Pamuk',
        ],
        correctIndex: 0,
        explanation: 'Tiftikten yumuşacık kazaklar örülür.',
      ),
      QuizQuestion(
        question: 'Gordion hangi kralın şehriydi?',
        options: [
          "Aslan Kral'ın",
          "Kral Midas'ın",
          "Kral Arthur'un",
        ],
        correctIndex: 1,
        explanation: 'Gordion, Friglerin başkentiydi.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'elazig',
    city: 'Elazığ',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(38.6748, 39.2225),
    tagline: 'Göllerin ve kalelerin şehrinde maceraya hazır mısın?',
    imagePath: 'assets/images/cities/elazig.jpeg',
    games: [
      GameType.quiz,
      GameType.skyMath,
      GameType.memory,
      GameType.flagMatch,
    ],
    landmarks: [
      CultureCard(
        emoji: '🏰',
        title: 'Harput Kalesi',
        description:
            'Yüksek kayaların üzerinde kurulu, binlerce yıllık bir kale.',
      ),
      CultureCard(
        emoji: '🌊',
        title: 'Hazar Gölü',
        description: 'Dağların arasında masmavi bir göl. Yazın burada yüzülür.',
      ),
      CultureCard(
        emoji: '⚡',
        title: 'Keban Barajı',
        description:
            "Fırat Nehri'nin üzerindedir. Suyun gücüyle elektrik üretir.",
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🕯️',
        title: 'Çayda çıra',
        description:
            'Ellerde mum dolu tabaklarla oynanan büyülü bir halk oyunu.',
      ),
      CultureCard(
        emoji: '🍇',
        title: 'Orcik',
        description: 'Üzüm suyuyla kaplanan cevizlerden yapılan bir tatlı.',
      ),
      CultureCard(
        emoji: '🍲',
        title: 'Harput köftesi',
        description: 'Bulgurlu minik köfteler, sulu bir yemek olarak pişer.',
      ),
      CultureCard(
        emoji: '🎶',
        title: 'Kürsübaşı',
        description:
            'Kış akşamları bir araya gelinir, sohbet edilir ve türküler söylenir.',
      ),
    ],
    funFacts: [
      "Harput'taki Buzluk Mağarası yazın buz gibi soğuk olur.",
      "Fırat, Türkiye'nin en uzun nehirlerinden biridir.",
      "Keban Baraj Gölü, Türkiye'nin en büyük baraj göllerindendir.",
      "Elazığ, Doğu Anadolu Bölgesi'ndedir.",
    ],
    phrases: [
      Phrase(
        text: 'Gakgoş',
        meaning: 'Elazığ\'da "kardeşim, arkadaşım" demenin sıcak yolu',
      ),
      Phrase(
        text: 'Hele gel!',
        meaning: 'Hadi, gel bakalım!',
      ),
      Phrase(
        text: 'Başım gözüm üstüne!',
        meaning: 'Seve seve yaparım!',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Çayda çıra oynayanlar ellerinde ne taşır?',
        options: [
          'Mumlu tabaklar',
          'Balonlar',
          'Şemsiyeler',
        ],
        correctIndex: 0,
        explanation: 'Mum ışıkları dansı çok güzel gösterir.',
      ),
      QuizQuestion(
        question: 'Keban Barajı ne üretir?',
        options: [
          'Peynir',
          'Elektrik',
          'Oyuncak',
        ],
        correctIndex: 1,
        explanation: 'Akan suyun gücü elektriğe dönüşür.',
      ),
      QuizQuestion(
        question: 'Keban Barajı hangi nehrin üzerindedir?',
        options: [
          'Nil',
          'Kızılırmak',
          'Fırat',
        ],
        correctIndex: 2,
        explanation: "Fırat Nehri, Doğu Anadolu'da doğar.",
      ),
      QuizQuestion(
        question: "Hazar Gölü'nün çevresinde ne vardır?",
        options: [
          'Dağlar',
          'Çöl',
          'Gökdelenler',
        ],
        correctIndex: 0,
        explanation: 'Hazar Gölü dağların arasında yer alır.',
      ),
      QuizQuestion(
        question: 'Buzluk Mağarası yazın nasıl olur?',
        options: [
          'Çok sıcak',
          'Soğuk',
          'Rengârenk',
        ],
        correctIndex: 1,
        explanation: 'Mağaradaki hava akımı yazın buz oluşmasını sağlar.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'kapadokya',
    city: 'Kapadokya',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(38.6431, 34.8289),
    tagline: 'Peribacalarının üstünde balonla uçalım!',
    imagePath: 'assets/images/cities/kapadokya.jpeg',
    games: [
      GameType.quiz,
      GameType.weather,
      GameType.wordBuilder,
      GameType.cloudPainting,
    ],
    landmarks: [
      CultureCard(
        emoji: '🍄',
        title: 'Peribacaları',
        description:
            'Mantara benzeyen dev kayalar. Onları rüzgâr ve yağmur şekillendirdi.',
      ),
      CultureCard(
        emoji: '⛪',
        title: 'Göreme Açık Hava Müzesi',
        description:
            'Kayaların içine oyulmuş eski kiliseler. Duvarlarında renkli resimler var.',
      ),
      CultureCard(
        emoji: '🔦',
        title: 'Derinkuyu Yeraltı Şehri',
        description:
            'Yerin altında kat kat odalar. Eskiden insanlar burada saklanırdı.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🎈',
        title: 'Sıcak hava balonu',
        description: 'Güneş doğarken gökyüzü rengârenk balonlarla dolar.',
      ),
      CultureCard(
        emoji: '🏺',
        title: 'Avanos çömleği',
        description:
            "Kızılırmak'ın kırmızı kiliyle yapılır. Ustalar ona elleriyle şekil verir.",
      ),
      CultureCard(
        emoji: '🍲',
        title: 'Testi kebabı',
        description:
            'Toprak testinin içinde pişer. Yemek zamanı testi kırılarak açılır!',
      ),
      CultureCard(
        emoji: '🐎',
        title: 'Güzel atlar',
        description:
            'Kapadokya adının "güzel atlar ülkesi" anlamına geldiği anlatılır.',
      ),
    ],
    funFacts: [
      'Peribacaları, eski yanardağların küllerinden oluşan yumuşak kayalardır.',
      'Balonlar içlerindeki hava ısındığı için yükselir.',
      'Yeraltı şehirlerinde mutfak, ahır ve kuyu bile vardı.',
      'Güvercinler için kayalara küçük yuvalar oyulmuştur.',
    ],
    phrases: [
      Phrase(
        text: 'Eline sağlık!',
        meaning: 'Güzel bir şey yapana teşekkür etmek için söylenir',
      ),
      Phrase(
        text: 'Buyur, gel!',
        meaning: 'Hoş geldin, içeri gir!',
      ),
      Phrase(
        text: 'Kolay gelsin!',
        meaning: 'Çömlek ustasına söyleyebileceğin güzel bir dilek',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Peribacaları neye benzer?',
        options: [
          'Mantara',
          'Arabaya',
          'Topa',
        ],
        correctIndex: 0,
        explanation: 'Tepelerindeki sert kaya, şapka gibi durur.',
      ),
      QuizQuestion(
        question: 'Sıcak hava balonu neden yükselir?',
        options: [
          'Kanatları olduğu için',
          'İçindeki hava ısındığı için',
          'Motoru çok güçlü olduğu için',
        ],
        correctIndex: 1,
        explanation: 'Sıcak hava, soğuk havadan daha hafiftir.',
      ),
      QuizQuestion(
        question: "Avanos'ta çömlek neyden yapılır?",
        options: [
          'Buzdan',
          'Kâğıttan',
          'Kilden',
        ],
        correctIndex: 2,
        explanation: "Kil, Kızılırmak'tan gelen özel bir topraktır.",
      ),
      QuizQuestion(
        question: 'Derinkuyu Yeraltı Şehri nerededir?',
        options: [
          'Yerin altında',
          'Bulutların üstünde',
          'Denizin dibinde',
        ],
        correctIndex: 0,
        explanation: 'Yaklaşık 85 metre derine iner.',
      ),
      QuizQuestion(
        question: 'Peribacalarını neler şekillendirdi?',
        options: [
          'Dev robotlar',
          'Rüzgâr ve yağmur',
          'Boya kalemleri',
        ],
        correctIndex: 1,
        explanation:
            'Rüzgâr ve su, kayaları binlerce yılda yavaş yavaş aşındırdı.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'trabzon',
    city: 'Trabzon',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(41.0027, 39.7168),
    tagline: 'Yemyeşil yaylalarda horon tepelim!',
    imagePath: 'assets/images/cities/trabzon.jpeg',
    games: [
      GameType.quiz,
      GameType.skyMath,
      GameType.memory,
    ],
    landmarks: [
      CultureCard(
        emoji: '⛪',
        title: 'Sümela Manastırı',
        description:
            'Dik bir kayalığa kurulmuştur. Ormanın üstünde asılı gibi durur.',
      ),
      CultureCard(
        emoji: '🏞️',
        title: 'Uzungöl',
        description: 'Dağların arasında yeşil bir vadide uzanan göl.',
      ),
      CultureCard(
        emoji: '🏡',
        title: 'Atatürk Köşkü',
        description: 'Çam ağaçları içinde bembeyaz bir köşk. Bugün müzedir.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🐟',
        title: 'Hamsi',
        description:
            "Karadeniz'in minik balığı. Tavası, pilavı, ekmeği yapılır!",
      ),
      CultureCard(
        emoji: '🧀',
        title: 'Kuymak',
        description: 'Mısır unu, tereyağı ve peynirle yapılır. Uzadıkça uzar!',
      ),
      CultureCard(
        emoji: '🎻',
        title: 'Kemençe',
        description: 'Üç telli küçük bir çalgı. Sesi çok neşelidir.',
      ),
      CultureCard(
        emoji: '💃',
        title: 'Horon',
        description: 'El ele tutuşarak hızlı hızlı oynanan halk oyunu.',
      ),
    ],
    funFacts: [
      'Uzungöl, yamaçtan düşen kayalar derenin önünü kapatınca oluştu.',
      'Karadeniz çok yağmur alır. Bu yüzden her yer yemyeşildir.',
      "Dünyada en çok fındık yetiştiren ülke Türkiye'dir.",
      'Yaylalar yazın serin olur. Bazı aileler yazı orada geçirir.',
    ],
    phrases: [
      Phrase(
        text: 'Uy!',
        meaning: 'Şaşırınca söylenen bir söz',
      ),
      Phrase(
        text: 'Uşak',
        meaning: 'Karadeniz\'de "çocuk" demektir',
      ),
      Phrase(
        text: 'Hayde!',
        meaning: 'Haydi!',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Trabzon hangi denizin kıyısındadır?',
        options: [
          'Akdeniz',
          'Karadeniz',
          'Ege Denizi',
        ],
        correctIndex: 1,
        explanation: "Trabzon, Karadeniz'in doğusunda bir liman şehridir.",
      ),
      QuizQuestion(
        question: 'Kemençenin kaç teli vardır?',
        options: [
          '3',
          '10',
          '20',
        ],
        correctIndex: 0,
        explanation: 'Kemençe üç tellidir ve yayla çalınır.',
      ),
      QuizQuestion(
        question: 'Horon nasıl oynanır?',
        options: [
          'Uyuyarak',
          'Yüzerek',
          'El ele tutuşarak',
        ],
        correctIndex: 2,
        explanation: 'Oyuncular yan yana dizilir ve birlikte hareket eder.',
      ),
      QuizQuestion(
        question: 'Kuymağın içinde ne vardır?',
        options: [
          'Çikolata',
          'Mısır unu ve peynir',
          'Karpuz',
        ],
        correctIndex: 1,
        explanation: 'Sıcak peynir kaşıkla uzar da uzar.',
      ),
      QuizQuestion(
        question: 'Karadeniz Bölgesi neden yemyeşildir?',
        options: [
          'Çok yağmur aldığı için',
          'Yeşile boyandığı için',
          'Hiç bulut olmadığı için',
        ],
        correctIndex: 0,
        explanation: 'Yağmur, ağaçların ve otların büyümesine yardım eder.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'gaziantep',
    city: 'Gaziantep',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(37.0662, 37.3833),
    tagline: 'Baklavanın ve mozaiklerin şehrinde lezzet avına çıkalım!',
    imagePath: 'assets/images/cities/gaziantep.jpeg',
    games: [
      GameType.quiz,
      GameType.flagMatch,
      GameType.weather,
      GameType.wordBuilder,
    ],
    landmarks: [
      CultureCard(
        emoji: '🖼️',
        title: 'Zeugma Mozaik Müzesi',
        description:
            'Minik taşlardan yapılmış dev resimler. En ünlüsü "Çingene Kızı" mozaiğidir.',
      ),
      CultureCard(
        emoji: '🏰',
        title: 'Gaziantep Kalesi',
        description:
            'Şehrin ortasındaki bir tepede yükselen çok eski bir kale.',
      ),
      CultureCard(
        emoji: '🔨',
        title: 'Bakırcılar Çarşısı',
        description: 'Ustalar burada bakırı "tak tak" döverek kap yapar.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🍯',
        title: 'Baklava',
        description:
            'İncecik hamurların arasına fıstık konur, üzerine şerbet dökülür.',
      ),
      CultureCard(
        emoji: '🥜',
        title: 'Antep fıstığı',
        description:
            'Yeşil içli lezzetli bir yemiş. Kabuğu olgunlaşınca kendiliğinden çatlar.',
      ),
      CultureCard(
        emoji: '👞',
        title: 'Yemeni',
        description: 'Elde dikilen renkli deri ayakkabı. Ayağı rahat ettirir.',
      ),
      CultureCard(
        emoji: '🧵',
        title: 'Kutnu kumaşı',
        description: 'Parlak ve renkli çizgili, elde dokunan bir kumaş.',
      ),
    ],
    funFacts: [
      "Gaziantep, UNESCO'nun Yaratıcı Şehirler Ağı'nda bir gastronomi şehridir.",
      'Bir mozaik, yan yana konan binlerce küçük taştan oluşur.',
      'İyi bir baklavada yaklaşık 40 kat incecik yufka olabilir.',
      'Şehrin eski adı Antep\'tir. "Gazi" unvanını 1921\'de aldı.',
    ],
    phrases: [
      Phrase(
        text: 'Hele gel!',
        meaning: 'Hadi, gel bakalım!',
      ),
      Phrase(
        text: 'Ziyade olsun!',
        meaning: 'Yemekten sonra söylenen "bereketli olsun" dileği',
      ),
      Phrase(
        text: 'Bıldır',
        meaning: 'Geçen yıl',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Baklavanın içine ne konur?',
        options: [
          'Zeytin',
          'Fıstık',
          'Patates',
        ],
        correctIndex: 1,
        explanation: 'Antep baklavası yeşil fıstığıyla ünlüdür.',
      ),
      QuizQuestion(
        question: 'Mozaik neyden yapılır?',
        options: [
          'Küçük taşlardan',
          'Bulutlardan',
          'Yapraklardan',
        ],
        correctIndex: 0,
        explanation: 'Renkli taşlar yan yana gelince resim olur.',
      ),
      QuizQuestion(
        question: '"Çingene Kızı" mozaiği hangi müzededir?',
        options: [
          'Louvre Müzesi',
          'Oyuncak Müzesi',
          'Zeugma Mozaik Müzesi',
        ],
        correctIndex: 2,
        explanation: 'Zeugma, Fırat kıyısında eski bir kentti.',
      ),
      QuizQuestion(
        question: 'Yemeni nedir?',
        options: [
          'Bir çeşit ayakkabı',
          'Bir çeşit çorba',
          'Bir çeşit araba',
        ],
        correctIndex: 0,
        explanation: 'Yemeni ustaları deriyi elle diker.',
      ),
      QuizQuestion(
        question: 'Bakırcılar ne yapar?',
        options: [
          'Ekmek',
          'Bakır kaplar',
          'Kitap',
        ],
        correctIndex: 1,
        explanation: 'Ustalar bakırı çekiçle döverek şekillendirir.',
      ),
    ],
  ),
  ExplorerStop(
    id: 'antalya',
    city: 'Antalya',
    country: 'Türkiye',
    flagEmoji: '🇹🇷',
    region: StopRegion.turkiye,
    location: LatLng(36.8969, 30.7133),
    tagline: 'Güneş, deniz ve şelaleler bizi bekliyor!',
    imagePath: 'assets/images/cities/antalya.jpeg',
    games: [
      GameType.cloudPainting,
      GameType.quiz,
      GameType.skyMath,
    ],
    landmarks: [
      CultureCard(
        emoji: '💦',
        title: 'Düden Şelalesi',
        description: "Suları yüksekten doğruca Akdeniz'e dökülür.",
      ),
      CultureCard(
        emoji: '🏟️',
        title: 'Aspendos Tiyatrosu',
        description:
            'Romalılardan kalma dev tiyatro. Sahnedeki ses en üst sıradan bile duyulur.',
      ),
      CultureCard(
        emoji: '🏛️',
        title: 'Hadrian Kapısı',
        description: 'Üç kemerli mermer kapı. Yaklaşık 1900 yaşındadır.',
      ),
    ],
    culture: [
      CultureCard(
        emoji: '🍊',
        title: 'Portakal',
        description: "Antalya'nın bahçeleri portakal ağaçlarıyla doludur.",
      ),
      CultureCard(
        emoji: '🐢',
        title: 'Caretta caretta',
        description:
            "Deniz kaplumbağası. Yumurtalarını Antalya'nın kumsallarına bırakır.",
      ),
      CultureCard(
        emoji: '🍌',
        title: 'Muz',
        description: 'Sıcak havayı sever. Alanya çevresinde bol bol yetişir.',
      ),
      CultureCard(
        emoji: '⛺',
        title: 'Yörükler',
        description:
            'Yazın hayvanlarıyla serin yaylalara göç eden topluluklar.',
      ),
    ],
    funFacts: [
      'Yavru kaplumbağalar yumurtadan çıkınca denize doğru koşar.',
      "Çıralı'daki Yanartaş'ta, kayaların arasından yıllardır küçük alevler çıkar.",
      "Antalya'da kışın bir günde hem kar hem deniz görebilirsin.",
      "Aspendos Tiyatrosu'nda bugün hâlâ konserler ve gösteriler yapılır.",
    ],
    phrases: [
      Phrase(
        text: 'Yayla',
        meaning: 'Yazın gidilen serin dağ yeri',
      ),
      Phrase(
        text: 'Oba',
        meaning: 'Yörük çadırlarının bir arada kurulduğu yer',
      ),
      Phrase(
        text: 'Hoş gelmişsin!',
        meaning: 'Hoş geldin!',
      ),
    ],
    quiz: [
      QuizQuestion(
        question: 'Antalya hangi denizin kıyısındadır?',
        options: [
          'Karadeniz',
          'Marmara Denizi',
          'Akdeniz',
        ],
        correctIndex: 2,
        explanation: "Akdeniz'in suyu yazın çok ılıktır.",
      ),
      QuizQuestion(
        question: 'Caretta caretta nedir?',
        options: [
          'Deniz kaplumbağası',
          'Bir çeşit kuş',
          'Bir çeşit balina',
        ],
        correctIndex: 0,
        explanation: 'Yumurtalarını geceleri kumsala gömer.',
      ),
      QuizQuestion(
        question: 'Kaplumbağa yuvası görürsek ne yapmalıyız?',
        options: [
          'Kazmalıyız',
          'Dokunmadan uzak durmalıyız',
          'Üstüne kale yapmalıyız',
        ],
        correctIndex: 1,
        explanation: 'Böylece yavrular güvenle denize ulaşır.',
      ),
      QuizQuestion(
        question: "Aspendos'ta hangi yapı ünlüdür?",
        options: [
          'Gökdelen',
          'Fabrika',
          'Tiyatro',
        ],
        correctIndex: 2,
        explanation: 'Tiyatro yaklaşık 1800 yıl önce yapıldı.',
      ),
      QuizQuestion(
        question: "Düden Şelalesi'nin suları nereye dökülür?",
        options: [
          'Denize',
          'Çöle',
          'Havuza',
        ],
        correctIndex: 0,
        explanation: "Sular falezlerden Akdeniz'e dökülür.",
      ),
    ],
  ),
];
