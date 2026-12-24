import 'dart:io';

import 'package:dunya_kasifi/core/services/sound_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeSoundBackend backend;
  late SoundService sound;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    backend = FakeSoundBackend();
    sound = await SoundService().init(backend: backend);
  });

  test('her efektin küçük bir ses dosyası vardır', () {
    for (final sfx in Sfx.values) {
      final file = File('assets/sounds/${sfx.name}.wav');
      expect(file.existsSync(), isTrue, reason: sfx.name);
      expect(file.lengthSync(), lessThan(100 * 1024));
    }
  });

  test('init çağrılmadan sessizdir ve hata vermez', () async {
    final silent = SoundService();
    await silent.play(Sfx.tap);
    await silent.speak('Merhaba');
    await silent.stopSpeaking();
    expect(await silent.hasVoice('tr-TR'), isFalse);
  });

  test('ses kapalıyken efekt de okuma da çalışmaz, tercih kalıcıdır', () async {
    await sound.play(Sfx.star);
    await sound.speak('Merhaba');
    expect(backend.played, ['sounds/star.wav']);
    expect(backend.spoken, ['Merhaba']);

    sound.enabled.value = false;
    await pumpEventQueue();
    await sound.play(Sfx.star);
    await sound.speak('Merhaba');
    expect(backend.played, hasLength(1));
    expect(backend.spoken, hasLength(1));
    expect(backend.stops, 1);

    final reopened = await SoundService().init(backend: backend);
    expect(reopened.enabled.value, isFalse);
    expect(reopened.speechEnabled.value, isTrue);
  });

  test('yalnızca sesli okuma kapatılabilir', () async {
    sound.speechEnabled.value = false;
    await sound.speak('Merhaba');
    await sound.play(Sfx.tap);
    expect(backend.spoken, isEmpty);
    expect(backend.played, hasLength(1));
  });

  test('ses motoru bozulursa ya da dil yoksa oyun sürer', () async {
    backend.broken = true;
    await sound.play(Sfx.tap);
    await sound.speak('Konnichiwa', languageCode: 'ja-JP');
    expect(backend.spoken, isEmpty);
  });

  test('internet isteyen ve yüklenmemiş sesler seçilmez', () {
    final voices = [
      {'name': 'net', 'locale': 'fr-FR', 'network_required': '1'},
      {
        'name': 'eksik',
        'locale': 'fr-FR',
        'network_required': '0',
        'features': 'notInstalled',
      },
      {'name': 'ca', 'locale': 'fr-CA', 'network_required': '0'},
      {'name': 'fr', 'locale': 'fr_FR', 'network_required': '0'},
      {'locale': 'tr-TR'},
    ];
    expect(pickOfflineVoice(voices, 'fr-FR')?['name'], 'fr');
    expect(pickOfflineVoice(voices, 'fr-BE')?['name'], 'ca');
    expect(pickOfflineVoice(voices, 'tr-TR'), isNull);
    expect(pickOfflineVoice(null, 'tr-TR'), isNull);
  });
}
