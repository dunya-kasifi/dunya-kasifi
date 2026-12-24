import 'dart:math' show max, min, pi;

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../core/app_colors.dart';
import '../../core/services/profile_service.dart';
import '../../core/services/sound_service.dart';
import '../../core/widgets/common.dart';
import '../../core/widgets/signature.dart';
import '../map/map_screen.dart';
import 'profile_pickers.dart';

/// Kısa tanışma: karşılama, karakter, araç, ekipman ve kaşif yemini.
/// Çocuk yarıda bırakırsa aynı adımdan devam eder.
class OnboardingScreen extends StatelessWidget {
  static const stepCount = 5;
  static const _lastStep = stepCount - 1;

  const OnboardingScreen({super.key});

  void _goTo(int step) {
    SoundService.to.play(Sfx.tap);
    ProfileService.to.setOnboardingStep(step);
  }

  Future<void> _finish(BuildContext context) async {
    SoundService.to.play(Sfx.complete);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _WelcomeCertificate(),
    );
    await ProfileService.to.completeOnboarding();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const MapScreen()));
  }

  @override
  Widget build(BuildContext context) => Obx(() {
        final step = min(ProfileService.to.onboardingStep.value, _lastStep);
        final page = switch (step) {
          0 => const _WelcomeStep(),
          1 => const _Step(
              title: 'Kaşifini seç',
              children: [
                AvatarPicker(),
                SizedBox(height: 20),
                NicknameField(),
              ],
            ),
          2 => const _Step(
              title: 'Neyle uçmak istersin?',
              children: [VehiclePicker()],
            ),
          3 => const _Step(
              title: 'Çantana ne koyalım?',
              subtitle: 'İstediğin kadar seçebilirsin.',
              children: [EquipmentPicker()],
            ),
          _ => const _PledgeStep(),
        };
        return PopScope(
          canPop: step == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _goTo(step - 1);
          },
          child: Scaffold(
            backgroundColor: AppColors.navy,
            body: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.navy, AppColors.deepBlue],
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    if (step > 0) _Progress(step: step),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: Duration(
                            milliseconds: context.reduceMotion ? 0 : 250),
                        child: KeyedSubtree(key: ValueKey(step), child: page),
                      ),
                    ),
                    _BottomBar(
                      onBack: step == 0 ? null : () => _goTo(step - 1),
                      nextLabel: switch (step) {
                        0 => 'Keşfetmeye başla',
                        _lastStep => 'Söz veriyorum!',
                        _ => 'Devam',
                      },
                      onNext: step == _lastStep
                          ? () => _finish(context)
                          : () => _goTo(step + 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      });
}

class _Progress extends StatelessWidget {
  final int step;

  const _Progress({required this.step});

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Adım $step / ${OnboardingScreen.stepCount - 1}',
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              for (var i = 1; i < OnboardingScreen.stepCount; i++)
                Expanded(
                  child: Container(
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color:
                          i <= step ? AppColors.warningColor : Colors.white24,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
}

class _BottomBar extends StatelessWidget {
  final VoidCallback? onBack;
  final String nextLabel;
  final VoidCallback onNext;

  const _BottomBar({
    required this.onBack,
    required this.nextLabel,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Row(children: [
            if (onBack != null) ...[
              IconButton.filled(
                onPressed: onBack,
                tooltip: 'Geri',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.navy,
                  minimumSize: const Size(56, 56),
                ),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: FilledButton(
                key: const ValueKey('onboarding-next'),
                onPressed: onNext,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.warningColor,
                  foregroundColor: AppColors.navy,
                  minimumSize: const Size(48, 56),
                ),
                child: Text(nextLabel, textAlign: TextAlign.center),
              ),
            ),
          ]),
        ),
      );
}

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep();

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final animationSize =
              min(constraints.maxHeight * 0.45, constraints.maxWidth * 0.7)
                  .clamp(110, 380)
                  .toDouble();
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: max(0, constraints.maxHeight - 40),
                minWidth: constraints.maxWidth,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                        color: AppColors.sea, shape: BoxShape.circle),
                    padding: EdgeInsets.all(animationSize * 0.06),
                    child: Lottie.asset(
                      'assets/animations/rocket.json',
                      width: animationSize,
                      height: animationSize,
                      animate: !context.reduceMotion,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.rocket_launch_rounded,
                        size: animationSize * 0.6,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Merhaba Kaşif!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Şehirleri gez, oyunlar oyna, pasaportunu damgalarla '
                    'doldur!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white, fontSize: 18, height: 1.4),
                  ),
                ],
              ),
            ),
          );
        },
      );
}

class _Step extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> children;

  const _Step({required this.title, this.subtitle, required this.children});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: CenteredBody(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceTint,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ],
          ),
        ),
      );
}

class _PledgeStep extends StatelessWidget {
  const _PledgeStep();

  @override
  Widget build(BuildContext context) => _Step(
        title: 'Kaşif Yemini',
        children: [
          const Text(
            'Dünyayı keşfetmeye, yeni şeyler öğrenmeye ve doğayı korumaya '
            'söz veriyorum!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              height: 1.45,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: SignaturePad(
                initial: ProfileService.to.signature,
                onChanged: ProfileService.to.setSignature,
              ),
            ),
          ),
        ],
      );
}

/// Yeminden sonra gösterilen kutlama; tek düğmesi oyunu başlatır.
class _WelcomeCertificate extends StatefulWidget {
  const _WelcomeCertificate();

  @override
  State<_WelcomeCertificate> createState() => _WelcomeCertificateState();
}

class _WelcomeCertificateState extends State<_WelcomeCertificate> {
  final _confetti = ConfettiController(duration: const Duration(seconds: 2));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!context.reduceMotion) _confetti.play();
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
        alignment: Alignment.topCenter,
        children: [
          AlertDialog(
            scrollable: true,
            title: const Text('Kaşif Akademisi’ne kabul edildin!',
                textAlign: TextAlign.center),
            content: Column(
              children: [
                const ExplorerAvatar(size: 96),
                const SizedBox(height: 10),
                Text(
                  ProfileService.to.displayName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepOrange,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Pasaportun hazır, aracın seni bekliyor. İyi yolculuklar!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17, height: 1.4),
                ),
              ],
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Maceraya başla'),
              ),
            ],
          ),
          IgnorePointer(
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirection: pi / 2,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 18,
              gravity: 0.2,
            ),
          ),
        ],
      );
}
