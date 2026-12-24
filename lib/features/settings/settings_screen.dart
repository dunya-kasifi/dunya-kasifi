import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/sound_service.dart';
import '../../core/widgets/common.dart';
import '../onboarding/profile_pickers.dart';
import 'parental_gate.dart';
import 'parents_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _reset(BuildContext context) async {
    if (!await askParent(context) || !context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Baştan başlansın mı?'),
        content: const Text(
          'Bütün yıldızlar, damgalar ve rozetler silinir. Bu geri alınamaz. '
          'Takma ad, karakter ve araç kalır.',
          style: TextStyle(fontSize: 16, height: 1.35),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFB3261E)),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Evet, sil'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ProgressService.to.reset();
    if (context.mounted) showHint(context, 'Yolculuk baştan başladı!');
  }

  Future<void> _openParents(BuildContext context) async {
    if (!await askParent(context) || !context.mounted) return;
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const ParentsScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final sound = SoundService.to;
    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
          child: CenteredBody(
            maxWidth: 680,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionTitle('Ses'),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Obx(() => Column(
                        children: [
                          SwitchListTile(
                            title: const Text('Sesler', style: _tileStyle),
                            subtitle: const Text('Oyundaki bütün sesler'),
                            secondary: const Icon(Icons.music_note_rounded),
                            value: sound.enabled.value,
                            onChanged: (on) {
                              sound.enabled.value = on;
                              sound.play(Sfx.tap);
                            },
                          ),
                          SwitchListTile(
                            title: const Text('Sesli okuma', style: _tileStyle),
                            subtitle: Text(sound.enabled.value
                                ? 'Metinleri ve sözleri okur'
                                : 'Kullanmak için önce sesleri aç'),
                            secondary: const Icon(Icons.record_voice_over),
                            value: sound.canSpeakNow,
                            onChanged: sound.enabled.value
                                ? (on) => sound.speechEnabled.value = on
                                : null,
                          ),
                        ],
                      )),
                ),
                const SectionTitle('Kaşifim'),
                const NicknameField(),
                const SizedBox(height: 14),
                const AvatarPicker(),
                const SectionTitle('Aracım'),
                const VehiclePicker(),
                const SectionTitle('Yetişkinler'),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.family_restroom_rounded),
                        title: const Text('Ebeveynler için', style: _tileStyle),
                        subtitle: const Text('Gizlilik, lisanslar ve sürüm'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _openParents(context),
                      ),
                      ListTile(
                        leading: const Icon(Icons.restart_alt_rounded),
                        title:
                            const Text('İlerlemeyi sıfırla', style: _tileStyle),
                        subtitle: const Text('Yıldızları ve damgaları siler'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _reset(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static const _tileStyle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.navy,
  );
}
