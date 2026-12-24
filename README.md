# Dünya Kaşifi

6-10 yaş arası çocuklar için eğitici keşif oyunu. Çocuk bir karakter ve araç seçer, haritada Türkiye'den ve dünyadan 24 durağı gezer, oynadıkça pasaportuna damga toplar.

- Reklam, uygulama içi satın alma, hesap ve veri toplama yoktur.
- İnternetsiz çalışır ve cihazdan hiçbir izin istemez.
- Dış bağlantılar yalnızca ebeveyn bölümündedir ve bir ebeveyn sorusuyla korunur.

[Tanıtım videosu (ilk sürüm)](https://youtu.be/0C4aFW_aM7U) · [Tanıtım sitesi](https://dunya-kasifi.github.io/dunya-kasifi-web/#anasayfa)

## Oyunda neler var?

- **24 durak:** 10'u Türkiye'den, 14'ü dünyadan. Her durakta görülecek yerler, kültür kartları, ilginç bilgiler ve sesli okunan kelimeler var.
- **7 oyun:** bilgi yarışması, hafıza kartları, gökyüzü matematiği, bayrak eşleştirme, hava durumu, bulut boyama ve kelime ustası. Zorluk yolculuk ilerledikçe artar, yanlış cevap oyunu bitirmez.
- **Pasaport:** damgalar, yıldızlar, rozetler ve yolculuk sertifikası.

## Geliştirme

Flutter 3.50 veya üzeri gerekir.

```bash
flutter pub get
flutter run
flutter test
```

| Klasör | İçerik |
| --- | --- |
| `lib/core/data` | Durakların içeriği (`stops_turkiye.dart`, `stops_dunya.dart`) ve kelime oyununun kelimeleri |
| `lib/core/services` | İlerleme kaydı, ses ve sesli okuma |
| `lib/features` | Tanışma, harita, durak, oyunlar, pasaport ve ayarlar ekranları |
| `tool/make_sounds.py` | Ses efektlerini üreten betik |
| `store` | Mağaza metinleri ve görselleri |

Yeni bir durak eklemek için içeriği ilgili dosyaya, görseli `assets/images/cities/<id>.jpeg` olarak ekleyin; `test/data/stops_test.dart` eksikleri gösterir.

Yayın adımları: [docs/RELEASE.md](docs/RELEASE.md)

## Lisans

MIT, ayrıntılar [LICENSE](LICENSE) dosyasında. Harita verisi [Natural Earth](https://www.naturalearthdata.com/) (kamu malı).

## Proje dokümanları

İlk sürümün proje dokümanları `documents` klasöründedir.

## Ekip

Mehmet Utku Meşe, İlayda Can, Ceren Aydın, Hilal Davas, Doğukan Yaşar
