import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';

import 'local_store.dart';

enum Sfx { tap, correct, wrong, star, complete, stamp }

/// Cihazın ses katmanı. Testlerde sahtesiyle değiştirilir.
abstract class SoundBackend {
  Future<void> prepare();
  Future<void> playAsset(String asset);
  Future<void> stopAll();

  /// [languageCode] için internetsiz çalışan bir ses var mı?
  Future<bool> hasOfflineVoice(String languageCode);
  Future<void> speak(String text, String languageCode);
  Future<void> stopSpeaking();
}

/// Ses efektleri ve sesli okuma. Oyunlar yalnızca bu arayüzü kullanır.
class SoundService extends GetxService {
  static SoundService get to => Get.find();

  static const storageKey = 'sound_v1';

  final LocalStore _store;

  /// [init] çağrılana kadar null kalır ve servis sessizdir.
  SoundBackend? _backend;

  SoundService({LocalStore? store}) : _store = store ?? const LocalStore();

  /// Ana ses anahtarı: kapalıyken efekt de sesli okuma da çalışmaz.
  final RxBool enabled = true.obs;

  /// Yalnızca sesli okuma için ek anahtar.
  final RxBool speechEnabled = true.obs;

  bool get canSpeakNow => enabled.value && speechEnabled.value;

  Future<SoundService> init({SoundBackend? backend}) async {
    final data = await _store.readMap(storageKey);
    enabled.value = data['enabled'] != false;
    speechEnabled.value = data['speech'] != false;
    everAll([enabled, speechEnabled], (_) => _onSettingsChanged());
    _backend = backend ?? DeviceSoundBackend();
    unawaited(_quietly(() => _backend!.prepare()));
    return this;
  }

  void _onSettingsChanged() {
    unawaited(_store.writeMap(storageKey, {
      'enabled': enabled.value,
      'speech': speechEnabled.value,
    }));
    if (!enabled.value) unawaited(_quietly(() async => _backend?.stopAll()));
    if (!canSpeakNow) unawaited(stopSpeaking());
  }

  Future<void> play(Sfx sfx) async {
    if (!enabled.value) return;
    await _quietly(() async => _backend?.playAsset('sounds/${sfx.name}.wav'));
  }

  /// Bu dil cihazda çevrimdışı okunabiliyor mu? Okunamıyorsa düğme gösterilmez.
  Future<bool> hasVoice(String languageCode) async {
    try {
      return await _backend?.hasOfflineVoice(languageCode) ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Cihazın çevrimdışı seslendirmesiyle okur; desteklenmiyorsa sessiz kalır.
  Future<void> speak(String text, {String languageCode = 'tr-TR'}) async {
    if (!canSpeakNow || text.trim().isEmpty) return;
    if (!await hasVoice(languageCode)) return;
    await _quietly(() async => _backend?.speak(text, languageCode));
  }

  Future<void> stopSpeaking() => _quietly(() async => _backend?.stopSpeaking());

  static Future<void> _quietly(Future<void>? Function() action) async {
    try {
      await action();
    } catch (_) {
      // Ses çalınamazsa oyun sessizce devam eder.
    }
  }
}

/// Çevrimdışı ses seçimi: internet isteyen ya da yüklenmemiş sesler elenir.
/// Tam eşleşme (`en-GB`) yoksa aynı dilin başka bir sesi kabul edilir.
Map<String, String>? pickOfflineVoice(Object? voices, String languageCode) {
  if (voices is! List) return null;
  String normalise(Object? code) => '$code'.replaceAll('_', '-').toLowerCase();
  final wanted = normalise(languageCode);
  final language = wanted.split('-').first;
  Map<String, String>? fallback;
  for (final voice in voices) {
    if (voice is! Map || voice['name'] == null || voice['locale'] == null) {
      continue;
    }
    if ('${voice['network_required']}' == '1') continue;
    if ('${voice['features']}'.contains('notInstalled')) continue;
    final locale = normalise(voice['locale']);
    if (locale.split('-').first != language) continue;
    final result = {
      'name': '${voice['name']}',
      'locale': '${voice['locale']}',
      if (voice['identifier'] != null) 'identifier': '${voice['identifier']}',
    };
    if (locale == wanted) return result;
    fallback ??= result;
  }
  return fallback;
}

/// Gerçek cihaz: efektler için audioplayers, okuma için sistem seslendirmesi.
class DeviceSoundBackend implements SoundBackend {
  final Map<String, Future<AudioPlayer>> _players = {};
  final FlutterTts _tts = FlutterTts();
  final Map<String, Map<String, String>?> _voices = {};
  Object? _allVoices;

  /// Uygulama arka plana geçince okuma susar.
  AppLifecycleListener? _lifecycle;

  @override
  Future<void> prepare() async {
    _lifecycle ??= AppLifecycleListener(onHide: _tts.stop);
    // Çalan müziği kesme; iPhone sessizdeyse sessiz kal.
    await AudioPlayer.global.setAudioContext(AudioContext(
      android: const AudioContextAndroid(
        contentType: AndroidContentType.sonification,
        usageType: AndroidUsageType.game,
        audioFocus: AndroidAudioFocus.none,
      ),
      iOS: AudioContextIOS(
        category: AVAudioSessionCategory.ambient,
        options: const {},
      ),
    ));
    for (final sfx in Sfx.values) {
      await _player('sounds/${sfx.name}.wav');
    }
    await _tts.setIosAudioCategory(
      IosTextToSpeechAudioCategory.ambient,
      const [],
    );
    await _tts.setSpeechRate(0.42);
  }

  Future<AudioPlayer> _player(String asset) => _players[asset] ??= () async {
        final player = AudioPlayer();
        await player.setReleaseMode(ReleaseMode.stop);
        await player.setPlayerMode(PlayerMode.lowLatency);
        await player.setSource(AssetSource(asset));
        return player;
      }();

  @override
  Future<void> playAsset(String asset) async {
    final player = await _player(asset);
    await player.stop();
    await player.resume();
  }

  @override
  Future<void> stopAll() async {
    for (final player in _players.values) {
      await (await player).stop();
    }
  }

  @override
  Future<bool> hasOfflineVoice(String languageCode) async =>
      await _voice(languageCode) != null;

  Future<Map<String, String>?> _voice(String languageCode) async {
    if (_voices[languageCode] case final known?) return known;
    // Ses listesi boş geldiyse (motor hazır değilse) sonraki denemede yenilenir.
    final cached = _allVoices;
    if (cached is! List || cached.isEmpty) _allVoices = await _tts.getVoices;
    return _voices[languageCode] = pickOfflineVoice(_allVoices, languageCode);
  }

  @override
  Future<void> speak(String text, String languageCode) async {
    final voice = await _voice(languageCode);
    if (voice == null) return;
    await _tts.stop();
    if (voice.containsKey('identifier')) {
      // iOS sesleri zaten cihazdadır; dilin varsayılan sesi en doğal olanıdır.
      await _tts.setLanguage(voice['locale']!);
    } else {
      await _tts.setVoice(voice);
    }
    await _tts.speak(text);
  }

  @override
  Future<void> stopSpeaking() => _tts.stop();
}
