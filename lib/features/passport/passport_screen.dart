import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/models/explorer_stop.dart';
import '../../core/services/profile_service.dart';
import '../../core/services/progress_service.dart';
import '../../core/widgets/common.dart';
import 'badges.dart';
import 'certificate_screen.dart';

String formatDay(DateTime date) => '${date.day.toString().padLeft(2, '0')}.'
    '${date.month.toString().padLeft(2, '0')}.${date.year}';

/// Damgalar, rozetler ve başarı sertifikası.
class PassportScreen extends StatelessWidget {
  const PassportScreen({super.key});

  void _openCertificate(BuildContext context) {
    if (ProgressService.to.totalStamps == 0) {
      showFriendlyDialog(
        context,
        emoji: '📜',
        title: 'Sertifikan hazırlanıyor',
        message: 'Bir duraktaki bütün oyunları bitirip ilk damganı '
            'kazanınca başarı sertifikan burada olacak!',
      );
      return;
    }
    Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const CertificateScreen()));
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Kaşif Pasaportu'),
            actions: [
              IconButton(
                onPressed: () => _openCertificate(context),
                tooltip: 'Başarı sertifikam',
                icon: const Icon(Icons.workspace_premium_rounded, size: 30),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: NestedScrollView(
              headerSliverBuilder: (context, _) => [
                const SliverToBoxAdapter(
                    child: CenteredBody(child: _PassportHeader())),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _TabsDelegate(
                      height: MediaQuery.textScalerOf(context).scale(20) + 28),
                ),
              ],
              body: const TabBarView(
                children: [
                  _StampPage(region: StopRegion.turkiye),
                  _StampPage(region: StopRegion.dunya),
                  _BadgePage(),
                ],
              ),
            ),
          ),
        ),
      );
}

class _TabsDelegate extends SliverPersistentHeaderDelegate {
  final double height;

  const _TabsDelegate({required this.height});

  @override
  double get minExtent => height;
  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) =>
      Material(
        color: Colors.white,
        elevation: overlaps ? 2 : 0,
        child: SizedBox(
          height: height,
          child: TabBar(
            labelPadding: const EdgeInsets.symmetric(horizontal: 4),
            labelColor: AppColors.navy,
            unselectedLabelColor: AppColors.mutedText,
            indicatorColor: AppColors.deepOrange,
            indicatorWeight: 4,
            labelStyle: const TextStyle(
              fontFamily: 'Quicksand',
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
            tabs: [
              for (final text in ['Türkiye', 'Dünya', 'Rozetler'])
                Tab(height: height - 4, child: Text(text, maxLines: 1)),
            ],
          ),
        ),
      );

  @override
  bool shouldRebuild(_TabsDelegate old) => old.height != height;
}

class _PassportHeader extends StatelessWidget {
  const _PassportHeader();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(12),
        child: Card(
          color: AppColors.navy,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const ExplorerAvatar(size: 72),
                const SizedBox(width: 14),
                Expanded(
                  child: Obx(() {
                    final progress = ProgressService.to;
                    final gear = ProfileService.to.equipment;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ProfileService.to.displayName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          explorerRank(progress),
                          style: const TextStyle(
                            color: AppColors.warningColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '⭐ ${progress.totalStars}/${progress.maxStars} yıldız',
                          style: _infoStyle,
                        ),
                        Text(
                          '🏅 ${progress.totalStamps}/${progress.stops.length} '
                          'damga',
                          style: _infoStyle,
                        ),
                        if (gear.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Wrap(
                              spacing: 10,
                              children: [
                                for (final item in equipmentOptions)
                                  if (gear.contains(item.id))
                                    Icon(item.icon,
                                        color: Colors.white,
                                        size: 22,
                                        semanticLabel: item.name),
                              ],
                            ),
                          ),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      );

  static const _infoStyle = TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );
}

class _StampPage extends StatelessWidget {
  final StopRegion region;

  const _StampPage({required this.region});

  @override
  Widget build(BuildContext context) => Obx(() {
        final progress = ProgressService.to;
        final stops = progress.stopsIn(region);
        final locked = region == StopRegion.dunya && !progress.isWorldOpen;
        return _ResponsiveWrap(
          minItemWidth: 140,
          intro: locked
              ? '🔒 ${progress.worldHint}'
              : '${stops.length} damgadan ${progress.stampCount(region)} '
                  'tanesi sende.',
          children: [
            for (final stop in stops)
              _Stamp(
                stop: stop,
                earned: progress.isStopCompleted(stop),
                date: progress.stamps[stop.id],
              ),
          ],
        );
      });
}

class _BadgePage extends StatelessWidget {
  const _BadgePage();

  @override
  Widget build(BuildContext context) => Obx(() {
        final badges = badgesFor(ProgressService.to);
        final earned = badges.where((b) => b.earned).length;
        return _ResponsiveWrap(
          minItemWidth: 280,
          intro: '${badges.length} rozetten $earned tanesi sende.',
          children: [for (final badge in badges) _BadgeCard(badge: badge)],
        );
      });
}

/// Ekrana sığan sayıda sütuna dizilen, içerik kadar uzayan kartlar.
class _ResponsiveWrap extends StatelessWidget {
  final double minItemWidth;
  final String intro;
  final List<Widget> children;

  const _ResponsiveWrap({
    required this.minItemWidth,
    required this.intro,
    required this.children,
  });

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 14, 12, 32),
        child: CenteredBody(
          maxWidth: 960,
          child: LayoutBuilder(builder: (context, constraints) {
            final columns =
                (constraints.maxWidth / minItemWidth).floor().clamp(1, 6);
            final width = (constraints.maxWidth - (columns - 1) * 12) / columns;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  intro,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 12,
                  runSpacing: 16,
                  children: [
                    for (final child in children)
                      SizedBox(width: width, child: child),
                  ],
                ),
              ],
            );
          }),
        ),
      );
}

class _Stamp extends StatelessWidget {
  final ExplorerStop stop;
  final bool earned;
  final DateTime? date;

  const _Stamp({required this.stop, required this.earned, this.date});

  @override
  Widget build(BuildContext context) => Semantics(
        label: '${stop.city} damgası, '
            '${earned ? 'kazanıldı' : 'henüz kazanılmadı'}',
        excludeSemantics: true,
        child: Column(
          children: [
            Transform.rotate(
              // Her damga biraz farklı basılmış gibi dursun.
              angle: earned ? (stop.city.length.isEven ? -0.1 : 0.08) : 0,
              child: Container(
                width: 112,
                height: 112,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: earned ? Colors.white : const Color(0xFFE4E9EE),
                  border: Border.all(
                    color:
                        earned ? AppColors.deepOrange : const Color(0xFF9AA5B1),
                    width: 4,
                  ),
                ),
                child: ClipOval(
                  child: earned
                      // Resmin altındaki yazı dışarıda kalsın, yalnızca sahne görünsün.
                      ? Transform.scale(
                          scale: 1.22,
                          alignment: Alignment.topCenter,
                          child:
                              AppImage(stop.imagePath, width: 94, height: 94),
                        )
                      : const Icon(Icons.approval_rounded,
                          size: 42, color: Color(0xFF7B8794)),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              stop.city,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: earned ? AppColors.navy : AppColors.mutedText,
              ),
            ),
            if (date case final day? when earned)
              Text(formatDay(day),
                  style: const TextStyle(
                      fontSize: 14, color: AppColors.mutedText)),
          ],
        ),
      );
}

class _BadgeCard extends StatelessWidget {
  final ExplorerBadge badge;

  const _BadgeCard({required this.badge});

  @override
  Widget build(BuildContext context) => MergeSemantics(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Opacity(
                  opacity: badge.earned ? 1 : 0.4,
                  child: ClipOval(
                    child: badge.image == null
                        ? Container(
                            width: 64,
                            height: 64,
                            color: badge.color,
                            child:
                                Icon(badge.icon, color: Colors.white, size: 36),
                          )
                        : AppImage(badge.image!,
                            width: 64, height: 64, fallbackIcon: badge.icon),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(badge.title,
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(badge.condition,
                          style: const TextStyle(fontSize: 15, height: 1.3)),
                      const SizedBox(height: 6),
                      Text(
                        badge.earned
                            ? '✅ Kazandın!'
                            : '${badge.current} / ${badge.target}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: badge.earned
                              ? AppColors.deepGreen
                              : AppColors.mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
