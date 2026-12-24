import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/services/profile_service.dart';
import '../../core/services/progress_service.dart';
import '../../core/widgets/common.dart';
import '../../core/widgets/signature.dart';
import 'badges.dart';
import 'passport_screen.dart';

/// Kaşifin o ana kadarki başarısını gösteren sertifika. Yalnızca ekranda
/// durur; uygulama onu hiçbir yere göndermez.
class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Başarı Sertifikam')),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: CenteredBody(
              maxWidth: 620,
              child: Obx(_certificate),
            ),
          ),
        ),
      );

  Widget _certificate() {
    final progress = ProgressService.to;
    final profile = ProfileService.to;
    final badges = badgesFor(progress).where((b) => b.earned).length;
    final lastStamp = progress.stamps.values
        .whereType<DateTime>()
        .fold<DateTime?>(
            null, (last, d) => last == null || d.isAfter(last) ? d : last);
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.deepOrange, width: 4),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBEF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.warningColor, width: 2),
        ),
        child: Column(
          children: [
            const Icon(Icons.workspace_premium_rounded,
                size: 56, color: AppColors.starColor),
            const Text(
              'Dünya Kaşifi Sertifikası',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 16),
            const ExplorerAvatar(size: 112),
            const SizedBox(height: 10),
            Text(
              profile.displayName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.deepOrange,
              ),
            ),
            Text(
              explorerRank(progress),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '${profile.vehicle.name} ile yola çıktı; '
              '${progress.totalStamps} durağın damgasını, '
              '${progress.totalStars} yıldızı ve $badges rozeti kazandı.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, height: 1.4),
            ),
            const SizedBox(height: 14),
            const Text(
              'Dünyayı keşfetmeye, yeni şeyler öğrenmeye ve doğayı korumaya '
              'söz verdi. Tebrikler!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.4),
            ),
            if (profile.signature.isNotEmpty) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: 192,
                child: AspectRatio(
                  aspectRatio: SignaturePad.aspectRatio,
                  child: CustomPaint(
                    painter: SignaturePainter(profile.signature.toList()),
                  ),
                ),
              ),
              const SizedBox(width: 192, child: Divider(thickness: 1.5)),
              const Text('Kaşifin imzası',
                  style: TextStyle(color: AppColors.mutedText)),
            ],
            if (lastStamp != null) ...[
              const SizedBox(height: 10),
              Text('Son damga: ${formatDay(lastStamp)}',
                  style: const TextStyle(color: AppColors.mutedText)),
            ],
          ],
        ),
      ),
    );
  }
}
