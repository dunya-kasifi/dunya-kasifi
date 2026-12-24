import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/widgets/common.dart';

final privacyPolicyUrl = Uri.parse('https://dunyakasifi.utkumese.com/gizlilik');

/// Harita verisinin kaynağını lisans sayfasına ekler.
void registerDataLicenses() {
  LicenseRegistry.addLicense(() => Stream.value(
        const LicenseEntryWithLineBreaks(
          ['Natural Earth (harita verisi)'],
          'Made with Natural Earth. Free vector and raster map data @ '
          'naturalearthdata.com.\n\n'
          'Natural Earth harita verileri kamu malıdır (public domain).',
        ),
      ));
}

/// Yalnızca ebeveyn kapısından geçilerek açılır; uygulamadaki tek dış
/// bağlantı buradadır.
class ParentsScreen extends StatefulWidget {
  const ParentsScreen({super.key});

  @override
  State<ParentsScreen> createState() => _ParentsScreenState();
}

class _ParentsScreenState extends State<ParentsScreen> {
  late final Future<String> _version = _readVersion();

  static Future<String> _readVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      return 'Sürüm ${info.version} (${info.buildNumber})';
    } catch (_) {
      return '';
    }
  }

  Future<void> _openPolicy() async {
    var opened = false;
    try {
      opened = await launchUrl(privacyPolicyUrl,
          mode: LaunchMode.externalApplication);
    } catch (_) {
      // Tarayıcı yoksa adres aşağıda yazıyla gösterilir.
    }
    if (opened || !mounted) return;
    await showFriendlyDialog(
      context,
      emoji: '🌐',
      title: 'Tarayıcı açılamadı',
      message: 'Gizlilik politikasını şu adreste okuyabilirsiniz:\n'
          '$privacyPolicyUrl',
      button: 'Tamam',
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Ebeveynler için')),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            child: CenteredBody(
              maxWidth: 680,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SectionTitle('Dünya Kaşifi ne öğretir?'),
                  const _Paragraph(
                    'Dünya Kaşifi, 6-10 yaş arası çocuklara Türkiye’den ve '
                    'dünyadan şehirleri tanıtan bir coğrafya oyunudur. '
                    'Çocuklar gezerken:',
                  ),
                  const _Bullet('şehirleri, ülkeleri ve haritadaki yerlerini,'),
                  const _Bullet('ünlü yapıları, yemekleri ve gelenekleri,'),
                  const _Bullet('farklı dillerden birkaç sözü öğrenir;'),
                  const _Bullet('mini oyunlarla işlem yapma, hatırlama, '
                      'dikkat ve kelime becerilerini çalıştırır.'),
                  const SectionTitle('Gizlilik'),
                  const _Paragraph(
                    'Bu uygulama hiçbir kişisel veri toplamaz. Hesap, reklam, '
                    'satın alma ve izleme yoktur; oynamak için internet '
                    'gerekmez.',
                  ),
                  const _Paragraph(
                    'Çocuğunuzun yazdığı takma ad, imzası, seçimleri ve oyun '
                    'ilerlemesi yalnızca bu cihazda saklanır; bize ya da '
                    'başkasına gönderilmez. Uygulamayı kaldırdığınızda bu '
                    'kayıtlar da silinir.',
                  ),
                  const _Paragraph(
                    'Sesli okuma, cihazınızda yüklü olan sesleri kullanır.',
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _openPolicy,
                    icon: const Icon(Icons.open_in_new_rounded),
                    label: const Text('Gizlilik politikası (web)'),
                  ),
                  const SectionTitle('Hakkında'),
                  const _Paragraph(
                    'Harita: Natural Earth (kamu malı veri). Uygulama açık '
                    'kaynak yazılımlar kullanır.',
                  ),
                  OutlinedButton.icon(
                    onPressed: () => showLicensePage(
                      context: context,
                      applicationName: 'Dünya Kaşifi',
                    ),
                    icon: const Icon(Icons.description_rounded),
                    label: const Text('Açık kaynak lisansları'),
                  ),
                  const SizedBox(height: 16),
                  FutureBuilder<String>(
                    future: _version,
                    builder: (context, snapshot) => Text(
                      snapshot.data ?? '',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class _Paragraph extends StatelessWidget {
  final String text;

  const _Paragraph(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(text, style: const TextStyle(fontSize: 16, height: 1.45)),
      );
}

class _Bullet extends StatelessWidget {
  final String text;

  const _Bullet(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 6, left: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ExcludeSemantics(
              child: Text('•  ', style: TextStyle(fontSize: 16, height: 1.45)),
            ),
            Expanded(
              child: Text(text,
                  style: const TextStyle(fontSize: 16, height: 1.45)),
            ),
          ],
        ),
      );
}
