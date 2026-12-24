import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'core/app_theme.dart';
import 'core/localization.dart';
import 'core/services/profile_service.dart';
import 'core/services/progress_service.dart';
import 'core/services/sound_service.dart';
import 'features/map/map_screen.dart';
import 'features/map/world_map.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/settings/parents_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  registerDataLicenses();
  await Future.wait([
    Get.put(ProfileService()).load(),
    Get.put(ProgressService()).load(),
    Get.put(SoundService()).init(),
  ]);
  unawaited(Get.put(WorldMapService()).load());
  runApp(const DunyaKasifiApp());
}

class DunyaKasifiApp extends StatelessWidget {
  const DunyaKasifiApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Dünya Kaşifi',
        theme: buildAppTheme(),
        locale: appLocale,
        supportedLocales: const [appLocale],
        localizationsDelegates: appLocalizationsDelegates,
        builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
          // Bütün ekranların üstü lacivert olduğundan durum çubuğu açık renkli.
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
            systemNavigationBarColor: Colors.transparent,
          ),
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.6,
            child: child!,
          ),
        ),
        home: ProfileService.to.onboardingDone.value
            ? const MapScreen()
            : const OnboardingScreen(),
      );
}
