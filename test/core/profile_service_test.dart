import 'dart:convert';

import 'package:dunya_kasifi/core/services/profile_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('profil kaydedilir ve geri gelir', () async {
    SharedPreferences.setMockInitialValues({});
    final profile = await ProfileService().load();
    expect(profile.onboardingDone.value, isFalse);
    await profile.setNickname('  Mavi   Kartal  ');
    await profile.setAvatar(3);
    await profile.setVehicle(2);
    await profile.toggleEquipment('compass');
    await profile.toggleEquipment('notebook');
    await profile.toggleEquipment('compass');
    await profile.setSignature([
      [const Offset(0.1, 0.2), const Offset(0.3, 0.4)],
    ]);
    await profile.setOnboardingStep(3);

    final reopened = await ProfileService().load();
    expect(reopened.displayName, 'Mavi Kartal');
    expect(reopened.avatarIndex.value, 3);
    expect(reopened.vehicle.name, vehicleOptions[2].name);
    expect(reopened.equipment, {'notebook'});
    expect(reopened.signature.single, hasLength(2));
    expect(reopened.onboardingStep.value, 3);
    await reopened.completeOnboarding();
    expect((await ProfileService().load()).onboardingDone.value, isTrue);
  });

  test('takma ad kısaltılır, boşsa karakterin adı kullanılır', () async {
    SharedPreferences.setMockInitialValues({});
    final profile = await ProfileService().load();
    await profile.setNickname('🚀' * 30);
    expect(profile.nickname.value.runes,
        hasLength(ProfileService.maxNicknameLength));
    await profile.setNickname('   ');
    expect(profile.displayName, avatarOptions.first.name);
  });

  test('bozuk değerler varsayılana döner', () async {
    SharedPreferences.setMockInitialValues({
      ProfileService.storageKey: jsonEncode({
        'nickname': 12,
        'avatar': 99,
        'vehicle': -1,
        'equipment': ['yok', 'binoculars', 4],
        'onboardingDone': 'evet',
        'onboardingStep': 'iki',
        'signature': [
          [0.1, 'x', 0.2],
          7,
        ],
      }),
    });
    final profile = await ProfileService().load();
    expect(profile.nickname.value, '');
    expect(profile.avatarIndex.value, 0);
    expect(profile.vehicleIndex.value, 0);
    expect(profile.equipment, {'binoculars'});
    expect(profile.onboardingDone.value, isFalse);
    expect(profile.onboardingStep.value, 0);
    expect(profile.signature, isEmpty);
  });
}
