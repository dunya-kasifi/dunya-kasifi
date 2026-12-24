import 'package:get/get.dart';

enum Sfx { tap, correct, wrong, star, complete, stamp }

/// Ses efektleri ve sesli okuma. Oyunlar yalnızca bu arayüzü kullanır.
class SoundService extends GetxService {
  static SoundService get to => Get.find();

  final RxBool enabled = true.obs;

  Future<void> play(Sfx sfx) async {}

  /// Cihazın çevrimdışı seslendirmesiyle okur; desteklenmiyorsa sessiz kalır.
  Future<void> speak(String text, {String languageCode = 'tr-TR'}) async {}

  Future<void> stopSpeaking() async {}
}
