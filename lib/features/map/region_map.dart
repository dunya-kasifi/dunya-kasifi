import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import '../../core/app_colors.dart';
import '../../core/models/explorer_stop.dart';
import '../../core/services/profile_service.dart';
import '../../core/services/progress_service.dart';
import '../../core/widgets/common.dart';
import 'world_map.dart';

/// Tek bir bölgenin (Türkiye ya da Dünya) çevrimdışı haritası.
class RegionMap extends StatefulWidget {
  final StopRegion region;
  final ValueChanged<ExplorerStop> onStopTap;

  const RegionMap({super.key, required this.region, required this.onStopTap});

  @override
  State<RegionMap> createState() => RegionMapState();
}

class RegionMapState extends State<RegionMap> with TickerProviderStateMixin {
  final _map = MapController();
  final _progress = ProgressService.to;

  late final AnimationController _camera = AnimationController(vsync: this);
  late final AnimationController _flight = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );
  VoidCallback? _cameraListener;

  /// Uçuş sırasında aracın konumu; dururken null (araç bulunduğu durakta).
  final _vehiclePosition = ValueNotifier<LatLng?>(null);

  /// Kara katmanı. Aynı nesne saklanır; böylece projeksiyon yalnızca bir kez
  /// hesaplanır ve kaydırma akıcı kalır.
  Widget? _land;
  WorldMap? _landSource;

  bool get _isWorld => widget.region == StopRegion.dunya;

  static final _turkiyeBounds =
      LatLngBounds(const LatLng(35.4, 25.4), const LatLng(42.6, 45.2));

  late final List<ExplorerStop> _stops = _progress.stopsIn(widget.region);

  double get _maxZoom => _isWorld ? 6 : 8.5;

  @override
  void dispose() {
    _camera.dispose();
    _flight.dispose();
    _vehiclePosition.dispose();
    _map.dispose();
    super.dispose();
  }

  double _minZoom(double width) => _isWorld
      // Dünya ekran genişliğinden küçülmesin.
      ? max(0.8, log(width / 256) / ln2).clamp(0.8, 3).toDouble()
      : 4;

  CameraFit get _regionFit {
    const padding = EdgeInsets.fromLTRB(28, 60, 28, 28);
    if (_isWorld && _stops.isNotEmpty) {
      return CameraFit.coordinates(
        coordinates: [for (final stop in _stops) stop.location],
        padding: padding,
        maxZoom: 4,
      );
    }
    return CameraFit.bounds(
      bounds: _turkiyeBounds,
      padding: const EdgeInsets.all(8),
    );
  }

  void _onMapReady() {
    final current = _progress.currentStop;
    if (current.region != widget.region) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_flight.isAnimating) focusOn(current);
    });
  }

  /// Durağı, komşu duraklar rahatça seçilecek kadar yakından gösterir.
  Future<void> focusOn(ExplorerStop stop) =>
      _moveCamera(stop.location, max(_map.camera.zoom, _isWorld ? 3.2 : 6));

  Future<void> showWholeRegion() {
    final target = _regionFit.fit(_map.camera);
    return _moveCamera(target.center, target.zoom);
  }

  Future<void> zoomBy(double delta) =>
      _moveCamera(_map.camera.center, _map.camera.zoom + delta);

  Future<void> _moveCamera(
    LatLng center,
    double zoom, {
    Duration duration = const Duration(milliseconds: 450),
  }) async {
    final targetZoom =
        zoom.clamp(_minZoom(_map.camera.size.x), _maxZoom).toDouble();
    _stopCamera();
    if (context.reduceMotion) {
      _map.move(center, targetZoom);
      return;
    }
    final from = _map.camera;
    final curve = CurvedAnimation(parent: _camera, curve: Curves.easeInOut);
    void tick() => _map.move(
          _between(from.center, center, curve.value),
          from.zoom + (targetZoom - from.zoom) * curve.value,
        );
    _cameraListener = tick;
    _camera
      ..duration = duration
      ..value = 0
      ..addListener(tick);
    try {
      await _camera.forward().orCancel;
    } on TickerCanceled {
      // Çocuk haritaya dokundu; kamera onun elinde.
    }
    curve.dispose();
    if (_cameraListener == tick) _stopCamera();
  }

  void _stopCamera() {
    if (_cameraListener case final listener?) {
      _camera.removeListener(listener);
      _cameraListener = null;
    }
    _camera.stop();
  }

  static LatLng _between(LatLng a, LatLng b, double t) => LatLng(
        a.latitude + (b.latitude - a.latitude) * t,
        a.longitude + (b.longitude - a.longitude) * t,
      );

  /// Aracı [from] konumundan [to] konumuna uçurur.
  Future<void> fly(LatLng from, LatLng to) async {
    if (context.reduceMotion) {
      _stopCamera();
      _map.move(to, _map.camera.zoom);
      return;
    }
    _vehiclePosition.value = from;
    final both = CameraFit.coordinates(
      coordinates: [from, to],
      padding: const EdgeInsets.fromLTRB(56, 96, 56, 56),
      maxZoom: max(_map.camera.zoom, _isWorld ? 3.2 : 6),
    ).fit(_map.camera);
    await _moveCamera(both.center, both.zoom);
    if (!mounted) return;

    final span = (to.latitude - from.latitude).abs() +
        (to.longitude - from.longitude).abs();
    final arc = min(span * 0.12, 9.0);
    void tick() {
      final t = Curves.easeInOut.transform(_flight.value);
      final p = _between(from, to, t);
      _vehiclePosition.value = LatLng(
        (p.latitude + sin(t * pi) * arc).clamp(-85, 85).toDouble(),
        p.longitude,
      );
    }

    _flight
      ..value = 0
      ..addListener(tick);
    try {
      await _flight.forward().orCancel;
    } on TickerCanceled {
      return;
    }
    _flight.removeListener(tick);
  }

  /// Uçuş bitti; araç artık kayıtlı durağında durur.
  void land() {
    if (mounted) _vehiclePosition.value = null;
  }

  Widget _buildLand(WorldMap? world) {
    if (world == null) return const SizedBox.shrink();
    if (_land != null && identical(_landSource, world)) return _land!;
    _landSource = world;
    final shapes = _isWorld ? world.dunya : world.turkiye;
    return _land = PolygonLayer(
      // Parçalar arka planda zaten sadeleştirildi.
      simplificationTolerance: 0,
      polygonLabels: false,
      polygons: [
        for (final shape in shapes)
          Polygon(
            points: shape.points,
            color: shape.countryId == turkiyeCountryId
                ? AppColors.turkiyeLand
                : AppColors.land[
                    shape.countryId.hashCode.abs() % AppColors.land.length],
            borderColor: Colors.white,
            borderStrokeWidth: shape.countryId == turkiyeCountryId ? 2 : 1,
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) => Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(child: _buildMap(constraints.maxWidth)),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: _MapButtons(
                onZoomIn: () => zoomBy(1),
                onZoomOut: () => zoomBy(-1),
                onShowAll: showWholeRegion,
              ),
            ),
          ],
        ),
      );

  Widget _buildMap(double width) => FlutterMap(
        mapController: _map,
        options: MapOptions(
          // Ekran ölçülene kadar kullanılan, sınırların içindeki başlangıç.
          initialCenter: _turkiyeBounds.center,
          initialZoom: _minZoom(width),
          initialCameraFit: _regionFit,
          minZoom: _minZoom(width),
          maxZoom: _maxZoom,
          backgroundColor: AppColors.sea,
          cameraConstraint: CameraConstraint.containCenter(
            bounds: _isWorld
                ? LatLngBounds(const LatLng(-55, -150), const LatLng(72, 175))
                : _turkiyeBounds,
          ),
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
          ),
          onMapReady: _onMapReady,
          onPointerDown: (_, __) {
            if (!_flight.isAnimating) _stopCamera();
          },
        ),
        children: [
          Obx(() => _buildLand(WorldMapService.to.map.value)),
          Obx(() => _buildRoute()),
          Obx(() => _buildPins()),
          Obx(() => _buildVehicle(
                _progress.currentStop.location,
                ProfileService.to.vehicle,
              )),
        ],
      );

  Widget _buildRoute() => PolylineLayer(
        polylines: [
          for (var i = 0; i + 1 < _stops.length; i++)
            Polyline(
              points: [_stops[i].location, _stops[i + 1].location],
              color: _progress.isUnlocked(_stops[i + 1])
                  ? AppColors.deepOrange
                  : AppColors.navy.withValues(alpha: 0.45),
              strokeWidth: 3.5,
              pattern: StrokePattern.dashed(segments: const [10, 8]),
            ),
        ],
      );

  Widget _buildPins() {
    int priority(ExplorerStop stop) => !_progress.isUnlocked(stop)
        ? 0
        : _progress.isStopCompleted(stop)
            ? 1
            : 2;
    // Açık duraklar en üstte çizilir ki kilitlilerin altında kalmasın.
    final sorted = [..._stops]
      ..sort((a, b) => priority(a).compareTo(priority(b)));
    return MarkerLayer(
      markers: [
        for (final stop in sorted)
          Marker(
            key: ValueKey('pin-${stop.id}'),
            point: stop.location,
            width: 52,
            height: 52,
            child: StopPin(
              stop: stop,
              number: _stops.indexOf(stop) + 1,
              unlocked: _progress.isUnlocked(stop),
              completed: _progress.isStopCompleted(stop),
              onTap: () => widget.onStopTap(stop),
            ),
          ),
      ],
    );
  }

  Widget _buildVehicle(LatLng parked, VehicleOption vehicle) =>
      ValueListenableBuilder<LatLng?>(
        valueListenable: _vehiclePosition,
        builder: (context, flying, _) => MarkerLayer(
          markers: [
            Marker(
              point: flying ?? parked,
              width: 56,
              height: 80,
              // Araç, dokunulabilen durağın hemen üstünde süzülür.
              alignment: Alignment.topCenter,
              child: IgnorePointer(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: const [
                        BoxShadow(blurRadius: 6, color: Colors.black38),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: AppImage(
                      vehicle.image,
                      width: 54,
                      height: 54,
                      fallbackIcon: Icons.flight_rounded,
                      label: 'Aracın: ${vehicle.name}',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

/// Haritadaki durak işareti: kilitli, açık ya da damgalı.
class StopPin extends StatelessWidget {
  final ExplorerStop stop;
  final int number;
  final bool unlocked;
  final bool completed;
  final VoidCallback onTap;

  const StopPin({
    super.key,
    required this.stop,
    required this.number,
    required this.unlocked,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = completed
        ? AppColors.deepGreen
        : unlocked
            ? AppColors.deepOrange
            : const Color(0xFF6B7785);
    final state = completed
        ? 'tamamlandı'
        : unlocked
            ? 'açık'
            : 'kilitli';
    return Semantics(
      button: true,
      label: '${stop.city} durağı, $state',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Container(
            width: unlocked ? 40 : 32,
            height: unlocked ? 40 : 32,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: const [
                BoxShadow(blurRadius: 5, color: Colors.black38),
              ],
            ),
            alignment: Alignment.center,
            child: completed
                ? const Icon(Icons.check_rounded, color: Colors.white, size: 24)
                : unlocked
                    ? Text(
                        '$number',
                        textScaler: TextScaler.noScaling,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    : const Icon(Icons.lock_rounded,
                        color: Colors.white, size: 16),
          ),
        ),
      ),
    );
  }
}

class _MapButtons extends StatelessWidget {
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onShowAll;

  const _MapButtons({
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onShowAll,
  });

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        elevation: 3,
        borderRadius: BorderRadius.circular(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onZoomIn,
              tooltip: 'Yakınlaştır',
              icon: const Icon(Icons.add_rounded, color: AppColors.navy),
            ),
            IconButton(
              onPressed: onZoomOut,
              tooltip: 'Uzaklaştır',
              icon: const Icon(Icons.remove_rounded, color: AppColors.navy),
            ),
            IconButton(
              onPressed: onShowAll,
              tooltip: 'Bütün haritayı göster',
              icon:
                  const Icon(Icons.zoom_out_map_rounded, color: AppColors.navy),
            ),
          ],
        ),
      );
}
