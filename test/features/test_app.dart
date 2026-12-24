import 'package:dunya_kasifi/core/app_theme.dart';
import 'package:dunya_kasifi/core/localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Tek bir ekranı uygulamanın temasıyla ve Türkçe metinleriyle açar.
class TestApp extends StatelessWidget {
  final Widget home;

  const TestApp({super.key, required this.home});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
        theme: buildAppTheme(),
        locale: appLocale,
        supportedLocales: const [appLocale],
        localizationsDelegates: appLocalizationsDelegates,
        home: home,
      );
}
