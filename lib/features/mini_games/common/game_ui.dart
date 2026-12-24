import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_colors.dart';
import '../../../core/services/sound_service.dart';

/// Ses servisi kayıtlıysa efekti çalar.
void playSfx(Sfx sfx) {
  if (Get.isRegistered<SoundService>()) SoundService.to.play(sfx);
}

void speakText(String text) {
  if (Get.isRegistered<SoundService>()) SoundService.to.speak(text);
}

void stopSpeaking() {
  if (Get.isRegistered<SoundService>()) SoundService.to.stopSpeaking();
}

/// Türkçe sesli okuma düğmesi. Cihazda internetsiz çalışan bir Türkçe ses yoksa
/// hiç görünmez; böylece çocuk ses çıkarmayan bir düğmeye dokunmaz.
class ReadAloudButton extends StatefulWidget {
  final String text;
  final String tooltip;
  final Color? color;

  const ReadAloudButton({
    super.key,
    required this.text,
    required this.tooltip,
    this.color,
  });

  @override
  State<ReadAloudButton> createState() => _ReadAloudButtonState();
}

class _ReadAloudButtonState extends State<ReadAloudButton> {
  late final Future<bool> _available = Get.isRegistered<SoundService>()
      ? SoundService.to.hasVoice('tr-TR')
      : Future.value(false);

  @override
  Widget build(BuildContext context) => FutureBuilder<bool>(
        future: _available,
        builder: (context, snapshot) {
          if (snapshot.data != true) return const SizedBox.shrink();
          return Obx(() => SoundService.to.canSpeakNow
              ? IconButton(
                  tooltip: widget.tooltip,
                  iconSize: 26,
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  color: widget.color,
                  onPressed: () => speakText(widget.text),
                  icon: const Icon(Icons.volume_up_rounded),
                )
              : const SizedBox.shrink());
        },
      );
}

/// Palet renginin, üzerinde beyaz yazı okunacak kadar koyu tonu.
Color deep(Color color) => Color.lerp(color, Colors.black, 0.35)!;

/// Palet renginin yumuşak arka plan tonu.
Color soft(Color color) => Color.lerp(color, Colors.white, 0.85)!;

/// Oyunların büyük, yuvarlak ana düğmesi.
class BigButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color color;
  final VoidCallback? onPressed;

  const BigButton({
    super.key,
    required this.label,
    required this.color,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: deep(color),
        foregroundColor: Colors.white,
        minimumSize: const Size(140, 54),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[Icon(icon), const SizedBox(width: 8)],
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Yuvarlak köşeli beyaz kart.
class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

enum FeedbackKind { success, encourage, info }

/// Ekranın altında duran geri bildirim alanı. Uzun yazılar kendi içinde kayar.
class FeedbackPanel extends StatelessWidget {
  final FeedbackKind kind;
  final String message;
  final String? title;

  /// Varsa "Devam" / "Bitir" düğmesi gösterilir.
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Verilirse yazı alanı hep bu yükseklikte kalır; ekran zıplamaz.
  final double? textHeight;

  const FeedbackPanel({
    super.key,
    required this.kind,
    required this.message,
    this.title,
    this.actionLabel,
    this.onAction,
    this.textHeight,
  });

  @override
  Widget build(BuildContext context) {
    final color = switch (kind) {
      FeedbackKind.success => AppColors.successColor,
      FeedbackKind.encourage => AppColors.tertiaryColor,
      FeedbackKind.info => AppColors.primaryColor,
    };
    final emoji = switch (kind) {
      FeedbackKind.success => '🌟',
      FeedbackKind.encourage => '💪',
      FeedbackKind.info => '💡',
    };
    final maxHeight = MediaQuery.sizeOf(context).height * 0.26;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: soft(color),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: textHeight ?? 0,
              maxHeight: textHeight ?? maxHeight,
            ),
            child: SingleChildScrollView(
              child: Semantics(
                liveRegion: true,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExcludeSemantics(
                      child: Text(emoji, style: const TextStyle(fontSize: 24)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (title != null)
                            Text(
                              title!,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textColor,
                              ),
                            ),
                          Text(
                            message,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: 10),
            BigButton(
              label: actionLabel!,
              icon: Icons.arrow_forward_rounded,
              color: color,
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }
}
