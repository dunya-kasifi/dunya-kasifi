import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/models/explorer_stop.dart';
import '../../core/services/profile_service.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/sound_service.dart';
import '../../core/widgets/common.dart';
import '../passport/passport_screen.dart';
import '../settings/settings_screen.dart';
import '../stop/stop_detail_screen.dart';
import 'region_map.dart';

/// Oyunun ana ekranı: harita, bölge seçimi ve durak kartları.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final _progress = ProgressService.to;
  final _maps = {
    for (final region in StopRegion.values) region: GlobalKey<RegionMapState>(),
  };
  late StopRegion _region = _progress.currentStop.region;
  bool _travelling = false;

  Future<void> _open(ExplorerStop stop) async {
    if (_travelling) return;
    SoundService.to.play(Sfx.tap);
    if (!_progress.isUnlocked(stop)) {
      await showFriendlyDialog(
        context,
        emoji: '🔒',
        title: '${stop.city} seni bekliyor',
        message: _progress.unlockHint(stop),
      );
      return;
    }
    _travelling = true;
    final from = _progress.currentStop;
    if (stop.region != _region) {
      setState(() => _region = stop.region);
      await WidgetsBinding.instance.endOfFrame;
    }
    final map = _maps[_region]!.currentState;
    if (from.id != stop.id) await map?.fly(from.location, stop.location);
    await _progress.travelTo(stop);
    map?.land();
    if (!mounted) return;
    final next = await Navigator.of(context).push<ExplorerStop>(
      MaterialPageRoute(builder: (_) => StopDetailScreen(stop: stop)),
    );
    _travelling = false;
    if (next != null && mounted) await _open(next);
  }

  void _selectRegion(StopRegion region) {
    // Araç havadayken harita değişirse uçuş yarıda kalır.
    if (_travelling) return;
    SoundService.to.play(Sfx.tap);
    setState(() => _region = region);
  }

  void _push(Widget screen) {
    if (_travelling) return;
    SoundService.to.play(Sfx.tap);
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Column(
          children: [
            _TopBar(
              onPassport: () => _push(const PassportScreen()),
              onSettings: () => _push(const SettingsScreen()),
            ),
            Expanded(
              child: LayoutBuilder(builder: (context, constraints) {
                final wide = constraints.maxWidth > constraints.maxHeight * 1.1;
                final map = RegionMap(
                  key: _maps[_region],
                  region: _region,
                  onStopTap: _open,
                );
                final panel = _StopPanel(
                  region: _region,
                  vertical: wide,
                  onRegion: _selectRegion,
                  onStop: _open,
                );
                return Flex(
                  direction: wide ? Axis.horizontal : Axis.vertical,
                  children: [
                    Expanded(child: map),
                    SizedBox(
                      width: wide
                          ? (constraints.maxWidth * 0.4)
                              .clamp(260, 360)
                              .toDouble()
                          : null,
                      child: panel,
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      );
}

class _TopBar extends StatelessWidget {
  final VoidCallback onPassport;
  final VoidCallback onSettings;

  const _TopBar({required this.onPassport, required this.onSettings});

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.navy,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
            child: Row(
              children: [
                const ExplorerAvatar(size: 44),
                const SizedBox(width: 10),
                Expanded(
                  child: Obx(() {
                    final progress = ProgressService.to;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ProfileService.to.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Semantics(
                          label: '${progress.totalStars} yıldız, '
                              '${progress.totalStamps} damga',
                          excludeSemantics: true,
                          child: Text(
                            '⭐ ${progress.totalStars}   '
                            '🏅 ${progress.totalStamps}',
                            maxLines: 1,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                IconButton(
                  onPressed: onPassport,
                  tooltip: 'Pasaportum',
                  icon: const Icon(Icons.menu_book_rounded,
                      color: Colors.white, size: 28),
                ),
                IconButton(
                  onPressed: onSettings,
                  tooltip: 'Ayarlar',
                  icon: const Icon(Icons.settings_rounded,
                      color: Colors.white, size: 28),
                ),
              ],
            ),
          ),
        ),
      );
}

class _StopPanel extends StatelessWidget {
  final StopRegion region;
  final bool vertical;
  final ValueChanged<StopRegion> onRegion;
  final ValueChanged<ExplorerStop> onStop;

  const _StopPanel({
    required this.region,
    required this.vertical,
    required this.onRegion,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        elevation: 8,
        child: SafeArea(
          top: false,
          left: !vertical,
          child: Obx(() {
            final progress = ProgressService.to;
            final stops = progress.stopsIn(region);
            final next = progress.nextStop;
            final locked = region == StopRegion.dunya && !progress.isWorldOpen;
            final hint = locked
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                    child: Text(
                      '🔒 ${progress.worldHint}',
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                : null;
            final list = _CardList(
              key: ValueKey(region),
              vertical: vertical,
              header: vertical ? hint : null,
              // Bu bölgede sıradaki durak yoksa liste baştan başlar.
              focusIndex: stops.indexWhere((s) => s.id == next?.id),
              cards: [
                for (final stop in stops)
                  StopCard(
                    key: ValueKey('card-${stop.id}'),
                    stop: stop,
                    isNext: stop.id == next?.id,
                    onTap: () => onStop(stop),
                  ),
              ],
            );
            return Column(
              mainAxisSize: vertical ? MainAxisSize.max : MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                  child: _RegionToggle(region: region, onRegion: onRegion),
                ),
                if (!vertical && hint != null) hint,
                vertical ? Expanded(child: list) : list,
              ],
            );
          }),
        ),
      );
}

/// Durak kartları; telefonda yatay şerit, geniş ekranda dikey liste.
/// Sıradaki durağın kartını kendiliğinden görünür yapar.
class _CardList extends StatefulWidget {
  final bool vertical;
  final Widget? header;
  final int focusIndex;
  final List<Widget> cards;

  const _CardList({
    super.key,
    required this.vertical,
    required this.header,
    required this.focusIndex,
    required this.cards,
  });

  @override
  State<_CardList> createState() => _CardListState();
}

class _CardListState extends State<_CardList> {
  static const _cardWidth = 232.0;
  final _focusKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scheduleFocus();
  }

  @override
  void didUpdateWidget(_CardList old) {
    super.didUpdateWidget(old);
    if (old.focusIndex != widget.focusIndex) _scheduleFocus();
  }

  void _scheduleFocus() => WidgetsBinding.instance.addPostFrameCallback((_) {
        final card = _focusKey.currentContext;
        if (card != null && widget.focusIndex > 0) {
          Scrollable.ensureVisible(card, alignment: 0.1);
        }
      });

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final (index, card) in widget.cards.indexed)
        Padding(
          key: index == widget.focusIndex ? _focusKey : null,
          padding: widget.vertical
              ? const EdgeInsets.fromLTRB(12, 10, 12, 0)
              : const EdgeInsets.only(right: 10),
          child:
              widget.vertical ? card : SizedBox(width: _cardWidth, child: card),
        ),
    ];
    return widget.vertical
        ? SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(children: [
              if (widget.header != null) widget.header!,
              ...cards
            ]),
          )
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(12, 10, 2, 12),
            child: Row(children: cards),
          );
  }
}

class _RegionToggle extends StatelessWidget {
  final StopRegion region;
  final ValueChanged<StopRegion> onRegion;

  const _RegionToggle({required this.region, required this.onRegion});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: _button(StopRegion.turkiye, 'Türkiye', Icons.map_rounded),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _button(
              StopRegion.dunya,
              'Dünya',
              ProgressService.to.isWorldOpen
                  ? Icons.public_rounded
                  : Icons.lock_rounded,
            ),
          ),
        ],
      );

  Widget _button(StopRegion value, String text, IconData icon) {
    final style = ButtonStyle(
      minimumSize: WidgetStateProperty.all(const Size(48, 48)),
      padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 10, vertical: 8)),
    );
    final label = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(text, maxLines: 1),
    );
    final selected = value == region;
    return Semantics(
      selected: selected,
      child: selected
          ? FilledButton.icon(
              style: style,
              onPressed: () => onRegion(value),
              icon: Icon(icon, size: 20),
              label: label,
            )
          : OutlinedButton.icon(
              style: style,
              onPressed: () => onRegion(value),
              icon: Icon(icon, size: 20),
              label: label,
            ),
    );
  }
}

class StopCard extends StatelessWidget {
  final ExplorerStop stop;
  final bool isNext;
  final VoidCallback onTap;

  const StopCard({
    super.key,
    required this.stop,
    required this.isNext,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final progress = ProgressService.to;
    final unlocked = progress.isUnlocked(stop);
    final completed = progress.isStopCompleted(stop);
    final status = !unlocked
        ? '🔒 Kilitli'
        : completed
            ? '🏅 ${progress.starsAt(stop)} yıldız'
            : isNext
                ? '👉 Sıradaki durak'
                : '⭐ ${progress.starsAt(stop)} yıldız';
    return Material(
      color: unlocked ? AppColors.surfaceTint : const Color(0xFFEDEFF2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: isNext ? AppColors.deepOrange : Colors.transparent,
          width: 2.5,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Opacity(
                  opacity: unlocked ? 1 : 0.45,
                  child: AppImage(stop.imagePath, width: 56, height: 56),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stop.city,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy,
                      ),
                    ),
                    Text(
                      status,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.mutedText,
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
}
