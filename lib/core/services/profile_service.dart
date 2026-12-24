import 'dart:ui' show Offset;

import 'package:flutter/material.dart' show IconData, Icons;
import 'package:get/get.dart';

import 'local_store.dart';

class AvatarOption {
  final String name;
  final String image;

  const AvatarOption(this.name, this.image);
}

class VehicleOption {
  final String name;
  final String image;

  const VehicleOption(this.name, this.image);
}

class EquipmentOption {
  final String id;
  final String name;
  final String description;
  final IconData icon;

  const EquipmentOption(this.id, this.name, this.description, this.icon);
}

const avatarOptions = [
  AvatarOption('Cesur Kaşif', 'assets/images/avatars/1.jpeg'),
  AvatarOption('Bilge Gezgin', 'assets/images/avatars/2.jpeg'),
  AvatarOption('Maceraperest', 'assets/images/avatars/3.jpeg'),
  AvatarOption('Doğa Dostu', 'assets/images/avatars/4.jpeg'),
  AvatarOption('Gizem Avcısı', 'assets/images/avatars/5.jpeg'),
  AvatarOption('Yıldız Gezgini', 'assets/images/avatars/6.jpeg'),
];

const vehicleOptions = [
  VehicleOption('Sihirli Halı', 'assets/images/vehicles/1.jpeg'),
  VehicleOption('Küçük Uçak', 'assets/images/vehicles/2.jpeg'),
  VehicleOption('Roket', 'assets/images/vehicles/3.jpeg'),
  VehicleOption('Sıcak Hava Balonu', 'assets/images/vehicles/4.jpeg'),
];

const equipmentOptions = [
  EquipmentOption('compass', 'Sihirli Pusula', 'Hep doğru yönü gösterir',
      Icons.explore_rounded),
  EquipmentOption('notebook', 'Not Defteri', 'Öğrendiklerini unutmazsın',
      Icons.menu_book_rounded),
  EquipmentOption('backpack', 'Kaşif Çantası', 'İçine her şey sığar',
      Icons.backpack_rounded),
  EquipmentOption('binoculars', 'Süper Dürbün', 'Uzakları yakın eder',
      Icons.visibility_rounded),
];

/// Kaşifin profili ve açılış (tanışma) adımları. Yalnızca cihazda saklanır.
class ProfileService extends GetxService {
  static ProfileService get to => Get.find();

  static const storageKey = 'profile_v1';
  static const maxNicknameLength = 14;

  final LocalStore _store;

  ProfileService({LocalStore? store}) : _store = store ?? const LocalStore();

  final RxString nickname = ''.obs;
  final RxInt avatarIndex = 0.obs;
  final RxInt vehicleIndex = 0.obs;
  final RxSet<String> equipment = <String>{}.obs;
  final RxBool onboardingDone = false.obs;
  final RxInt onboardingStep = 0.obs;

  /// Kaşif yeminindeki imza; her nokta imza alanına göre 0-1 arasındadır.
  final RxList<List<Offset>> signature = <List<Offset>>[].obs;

  AvatarOption get avatar => avatarOptions[avatarIndex.value];
  VehicleOption get vehicle => vehicleOptions[vehicleIndex.value];

  /// Takma ad yazılmadıysa seçilen karakterin adı kullanılır.
  String get displayName =>
      nickname.value.isEmpty ? avatar.name : nickname.value;

  Future<ProfileService> load() async {
    final data = await _store.readMap(storageKey);
    final name = data['nickname'];
    nickname.value = name is String ? cleanNickname(name) : '';
    avatarIndex.value = _index(data['avatar'], avatarOptions.length);
    vehicleIndex.value = _index(data['vehicle'], vehicleOptions.length);
    final known = {for (final option in equipmentOptions) option.id};
    final saved = data['equipment'];
    equipment.assignAll([
      if (saved is List)
        for (final id in saved)
          if (id is String && known.contains(id)) id,
    ]);
    onboardingDone.value = data['onboardingDone'] == true;
    final step = data['onboardingStep'];
    onboardingStep.value = step is int && step > 0 ? step : 0;
    signature.assignAll(_parseSignature(data['signature']));
    return this;
  }

  static int _index(Object? raw, int length) =>
      raw is int && raw >= 0 && raw < length ? raw : 0;

  static List<List<Offset>> _parseSignature(Object? raw) {
    if (raw is! List) return [];
    final strokes = <List<Offset>>[];
    for (final stroke in raw) {
      if (stroke is! List) continue;
      final points = <Offset>[];
      for (var i = 0; i + 1 < stroke.length; i += 2) {
        final x = stroke[i], y = stroke[i + 1];
        if (x is num && y is num) {
          points.add(Offset(x.toDouble(), y.toDouble()));
        }
      }
      if (points.isNotEmpty) strokes.add(points);
    }
    return strokes;
  }

  static String cleanNickname(String raw) {
    final text = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    final short = String.fromCharCodes(text.runes.take(maxNicknameLength));
    return short.trim();
  }

  Future<void> save() => _store.writeMap(storageKey, {
        'nickname': nickname.value,
        'avatar': avatarIndex.value,
        'vehicle': vehicleIndex.value,
        'equipment': equipment.toList(),
        'onboardingDone': onboardingDone.value,
        'onboardingStep': onboardingStep.value,
        'signature': [
          for (final stroke in signature)
            [
              for (final point in stroke) ...[
                double.parse(point.dx.toStringAsFixed(3)),
                double.parse(point.dy.toStringAsFixed(3)),
              ],
            ],
        ],
      });

  Future<void> setNickname(String value) {
    nickname.value = cleanNickname(value);
    return save();
  }

  Future<void> setAvatar(int index) {
    avatarIndex.value = index;
    return save();
  }

  Future<void> setVehicle(int index) {
    vehicleIndex.value = index;
    return save();
  }

  Future<void> toggleEquipment(String id) {
    equipment.contains(id) ? equipment.remove(id) : equipment.add(id);
    return save();
  }

  Future<void> setOnboardingStep(int step) {
    onboardingStep.value = step;
    return save();
  }

  Future<void> setSignature(List<List<Offset>> strokes) {
    signature.assignAll(strokes);
    return save();
  }

  Future<void> completeOnboarding() {
    onboardingDone.value = true;
    onboardingStep.value = 0;
    return save();
  }
}
