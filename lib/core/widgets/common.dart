import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app_colors.dart';
import '../services/profile_service.dart';
import '../services/sound_service.dart';

/// Yerel görsel; bellekte ekranda göründüğü boyutta tutulur, dosya yoksa
/// yerine renkli bir simge gösterilir.
class AppImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData fallbackIcon;
  final String? label;

  const AppImage(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.landscape_rounded,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final logicalWidth = width ?? MediaQuery.sizeOf(context).width;
    // Dikey görsellerin `cover` ile kırpılırken bulanıklaşmaması için pay.
    final cacheWidth =
        (logicalWidth * MediaQuery.devicePixelRatioOf(context) * 1.2)
            .clamp(48, 1024)
            .round();
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      cacheWidth: cacheWidth,
      semanticLabel: label,
      excludeFromSemantics: label == null,
      errorBuilder: (context, _, __) => Container(
        width: width,
        height: height,
        color: AppColors.sea,
        alignment: Alignment.center,
        child: Icon(
          fallbackIcon,
          size: ((width ?? 96) * 0.5).clamp(18, 72).toDouble(),
          color: AppColors.deepBlue,
          semanticLabel: label,
        ),
      ),
    );
  }
}

/// İçeriği tablette ortalayıp okunabilir genişlikte tutar.
class CenteredBody extends StatelessWidget {
  final double maxWidth;
  final Widget child;

  const CenteredBody({super.key, this.maxWidth = 760, required this.child});

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      );
}

class StarRow extends StatelessWidget {
  final int stars;
  final double size;

  const StarRow({super.key, required this.stars, this.size = 24});

  @override
  Widget build(BuildContext context) => Semantics(
        label: '3 yıldızdan $stars tanesi kazanıldı',
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 3; i++)
                Icon(
                  i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: size,
                  color:
                      i < stars ? AppColors.starColor : const Color(0xFF7B8794),
                ),
            ],
          ),
        ),
      );
}

/// Kaşifin seçtiği karakter, yuvarlak çerçevede.
class ExplorerAvatar extends StatelessWidget {
  final double size;

  const ExplorerAvatar({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) => Obx(() => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: AppImage(
          ProfileService.to.avatar.image,
          width: size,
          height: size,
          fallbackIcon: Icons.face_rounded,
        ),
      ));
}

/// Metni cihazın çevrimdışı sesiyle okur. Bu dilde ses yoksa hiç görünmez.
class SpeakButton extends StatefulWidget {
  final String text;
  final String languageCode;

  const SpeakButton({
    super.key,
    required this.text,
    this.languageCode = 'tr-TR',
  });

  @override
  State<SpeakButton> createState() => _SpeakButtonState();
}

class _SpeakButtonState extends State<SpeakButton> {
  late final Future<bool> _available =
      SoundService.to.hasVoice(widget.languageCode);

  void _speak() {
    final sound = SoundService.to;
    if (sound.canSpeakNow) {
      sound.speak(widget.text, languageCode: widget.languageCode);
    } else {
      showHint(context, 'Sesli okuma kapalı. Ayarlar’dan açabilirsin.');
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<bool>(
        future: _available,
        builder: (context, snapshot) => snapshot.data != true
            ? const SizedBox.shrink()
            : Obx(() => IconButton.filledTonal(
                  onPressed: _speak,
                  tooltip: 'Sesli oku: ${widget.text}',
                  icon: Icon(SoundService.to.canSpeakNow
                      ? Icons.volume_up_rounded
                      : Icons.volume_off_rounded),
                )),
      );
}

/// Kısa, kaybolan ipucu.
void showHint(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Kaşife bir şeyi açıklayan, tek düğmeli sevimli pencere.
Future<void> showFriendlyDialog(
  BuildContext context, {
  required String emoji,
  required String title,
  required String message,
  String button = 'Anladım!',
}) =>
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Column(
          children: [
            ExcludeSemantics(
                child: Text(emoji, style: const TextStyle(fontSize: 48))),
            const SizedBox(height: 8),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 17, height: 1.4),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(button),
          ),
        ],
      ),
    );

/// Bölüm başlığı.
class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 10),
        child: Semantics(
          header: true,
          child: Text(text, style: Theme.of(context).textTheme.titleLarge),
        ),
      );
}

extension ReducedMotion on BuildContext {
  /// Kullanıcı cihazda animasyonları kapattıysa true.
  bool get reduceMotion => MediaQuery.disableAnimationsOf(this);
}
