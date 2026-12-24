import 'package:flutter/material.dart';

/// Uygulamanın renkleri. Beyaz üzerine yazı ya da beyaz yazılı düğme için
/// [navy] ve [deepBlue] kullanın; parlak renkler süs ve ikon içindir.
class AppColors {
  // Ana renkler
  static const Color primaryColor =
      Color(0xFF00B0FF); // Parlak mavi - Ana tema rengi
  static const Color secondaryColor =
      Color(0xFF00C853); // Parlak yeşil - İkincil tema rengi
  static const Color tertiaryColor =
      Color(0xFFFF6D00); // Canlı turuncu - Üçüncü tema rengi
  static const Color quaternaryColor =
      Color(0xFFFF4081); // Canlı pembe - Dördüncü tema rengi
  static const Color quinaryColor =
      Color(0xFFAA00FF); // Canlı mor - Beşinci tema rengi

  // Okunabilir koyu tonlar (beyazla kontrast >= 4.5)
  static const Color navy = Color(0xFF1A237E);
  static const Color deepBlue = Color(0xFF0B6BAF);
  static const Color deepGreen = Color(0xFF1B7A3D);
  static const Color deepOrange = Color(0xFFB84300);

  // Arka plan ve metin renkleri
  static const Color backgroundColor = Colors.white;
  static const Color surfaceTint = Color(0xFFEFF7FD);

  /// Durak resimlerinin zemin rengi.
  static const Color cream = Color(0xFFFDF0C4);
  static const Color textColor =
      Color(0xFF212121); // Koyu gri - Okunabilir metin
  static const Color mutedText = Color(0xFF52606D);

  // Harita
  static const Color sea = Color(0xFFA9DCF5);
  static const Color turkiyeLand = Color(0xFFFFC94D);
  static const List<Color> land = [
    Color(0xFFC5E1A5),
    Color(0xFFDCE9A8),
    Color(0xFFB2DFB0),
    Color(0xFFF3E3B3),
    Color(0xFFD5E8C0),
  ];

  // Durum renkleri
  static const Color successColor = Color(0xFF00C853); // Parlak yeşil - Başarı
  static const Color errorColor = Color(0xFFFF1744); // Canlı kırmızı - Hata
  static const Color warningColor = Color(0xFFFFD600); // Parlak sarı - Uyarı
  static const Color disabledColor = Color(0xFFBDBDBD); // Gri - Devre dışı
  static const Color starColor = Color(0xFFD98200);
}
