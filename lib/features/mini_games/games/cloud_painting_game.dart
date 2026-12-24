import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/models/explorer_stop.dart';
import '../../../core/services/sound_service.dart';
import '../common/game_shell.dart';
import '../common/game_ui.dart';
import '../common/scoring.dart';
import '../common/turkish_text.dart';
import 'cloud_colors.dart';

/// Renkleri karıştırıp bulutları parmakla boyama oyunu.
class CloudPaintingGame extends StatelessWidget {
  final ExplorerStop stop;
  final Random? random;

  const CloudPaintingGame({super.key, required this.stop, this.random});

  static const _accent = AppColors.primaryColor;

  @override
  Widget build(BuildContext context) {
    return GameShell(
      stop: stop,
      type: GameType.cloudPainting,
      emoji: '🎨',
      accent: _accent,
      steps: cloudRounds,
      instructions: const [
        'Bulutun hangi renge boyanacağını oku.',
        'Boya kaplarına dokun. İki boya seçersen karışırlar!',
        'Sonra parmağını bulutun üzerinde gezdirip her yerini boya.',
      ],
      builder: (context, session) => _CloudBody(
        difficulty: difficultyFor(stop),
        session: session,
        random: random,
      ),
    );
  }
}

class _CloudBody extends StatefulWidget {
  final Difficulty difficulty;
  final GameSession session;
  final Random? random;

  const _CloudBody({
    required this.difficulty,
    required this.session,
    required this.random,
  });

  @override
  State<_CloudBody> createState() => _CloudBodyState();
}

class _CloudBodyState extends State<_CloudBody> {
  /// Bulutun bu kadarı boyanınca gerisi kendiliğinden dolar.
  static const _enough = 0.8;

  late final List<CloudColor> _targets =
      buildCloudTargets(widget.difficulty, random: widget.random);
  int _index = 0;
  int _slips = 0;
  int _cleanClouds = 0;
  bool _painted = false;

  /// Seçim sırasıyla en çok iki boya.
  final List<PaintPot> _pots = [];
  final Set<CloudColor> _wrongMixes = {};
  String? _tip;

  // Boyama noktaları ve kapsama hücreleri 0–1 aralığında, ekran boyutundan
  // bağımsız tutulur.
  final List<Offset> _dabs = [];
  final Set<Offset> _uncovered = {};
  int _cellCount = 1;
  Size _canvas = Size.zero;
  Offset? _lastTouch;

  CloudColor get _target => _targets[_index];
  CloudColor? get _brush => mixPaints(_pots.toSet());
  bool get _isLast => _index == _targets.length - 1;
  double get _brushRadius => _canvas.shortestSide * 0.17;

  void _resetCells(Size size) {
    if (size == _canvas) return;
    _canvas = size;
    final path = cloudPath(size);
    final cells = [
      for (var x = 0.02; x < 1; x += 0.04)
        for (var y = 0.03; y < 1; y += 0.06)
          if (path.contains(Offset(x * size.width, y * size.height)))
            Offset(x, y),
    ];
    _cellCount = max(1, cells.length);
    _uncovered
      ..clear()
      ..addAll(cells);
    _dabs.forEach(_cover);
  }

  void _cover(Offset dab) {
    final center = dab.scale(_canvas.width, _canvas.height);
    _uncovered.removeWhere(
      (cell) =>
          (cell.scale(_canvas.width, _canvas.height) - center).distance <=
          _brushRadius,
    );
  }

  void _togglePot(PaintPot pot) {
    playSfx(Sfx.tap);
    setState(() {
      _tip = null;
      if (!_pots.remove(pot)) {
        if (_pots.length == 2) _pots.removeAt(0);
        _pots.add(pot);
      }
    });
  }

  /// Fırça doğru renkteyse true; değilse nazikçe yol gösterir.
  bool _brushReady() {
    final brush = _brush;
    if (brush == _target) return true;
    setState(() {
      if (brush == null) {
        _tip = 'Önce aşağıdan bir boya seç.';
        return;
      }
      if (_wrongMixes.add(brush)) {
        _slips++;
        playSfx(Sfx.wrong);
      }
      _tip = 'Bu ${brush.label} oldu. ${_recipeHint(_target)}';
    });
    return false;
  }

  static String _recipeHint(CloudColor color) => color.isMix
      ? '${_capitalized(color.label)} için: ${color.recipeText}.'
      : 'Yalnızca ${turkishLower(color.recipeText)} boyayı seç.';

  static String _capitalized(String text) =>
      '${turkishUpper(text[0])}${text.substring(1)}';

  void _startStroke(Offset local) {
    _lastTouch = null;
    if (_painted || !_brushReady()) return;
    _paintTo(local);
  }

  /// Son dokunuştan [local] noktasına kadar boyar; hızlı çizgilerde boşluk
  /// kalmasın diye arayı doldurur.
  void _paintTo(Offset local) {
    if (_painted || _canvas.isEmpty || _brush != _target) return;
    final from = _lastTouch ?? local;
    final distance = (local - from).distance;
    if (_lastTouch != null && distance < 4) return;
    _lastTouch = local;
    final steps = max(1, (distance / (_brushRadius * 0.5)).ceil());
    setState(() {
      _tip = null;
      for (var i = 1; i <= steps; i++) {
        final point = Offset.lerp(from, local, i / steps)!;
        final dab = Offset(point.dx / _canvas.width, point.dy / _canvas.height);
        _dabs.add(dab);
        _cover(dab);
      }
      if (1 - _uncovered.length / _cellCount >= _enough) _completeCloud();
    });
  }

  void _completeCloud() {
    _painted = true;
    if (_wrongMixes.isEmpty) _cleanClouds++;
    playSfx(Sfx.correct);
    widget.session.reportProgress(_index + 1);
  }

  /// Ekran okuyucuyla oynayanlar için: tek dokunuşla boyar.
  void _paintAll() {
    if (_painted || !_brushReady()) return;
    setState(_completeCloud);
  }

  void _next() {
    if (_isLast) {
      widget.session.finish(
        stars: starsForSlips(_slips, forTwo: 3),
        score: scoreFor(firstTry: _cleanClouds, total: _targets.length),
      );
      return;
    }
    playSfx(Sfx.tap);
    setState(() {
      _index++;
      _painted = false;
      _pots.clear();
      _wrongMixes.clear();
      _dabs.clear();
      _tip = null;
      _canvas = Size.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    final target = _target;
    final showRecipe =
        widget.difficulty == Difficulty.easy && target.isMix && !_painted;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SoftCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                _Swatch(color: target.color, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bulutu ${target.label} yap!',
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textColor,
                        ),
                      ),
                      if (showRecipe)
                        Text(
                          target.recipeText,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(child: _buildCanvas(target)),
        if (_painted)
          FeedbackPanel(
            kind: FeedbackKind.success,
            title: 'Harika bir bulut oldu!',
            message: target.isMix
                ? '${target.recipeText} = ${target.label}'
                : '${_capitalized(target.label)} bir ana renktir.',
            actionLabel: _isLast ? 'Bitir' : 'Devam',
            onAction: _next,
          )
        else
          _buildPalette(),
      ],
    );
  }

  Widget _buildCanvas(CloudColor target) => Padding(
        padding: const EdgeInsets.all(12),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560, maxHeight: 380),
            child: LayoutBuilder(
              builder: (context, box) {
                _resetCells(box.biggest);
                return Semantics(
                  label: _painted
                      ? '${_capitalized(target.label)} bulut, boyandı'
                      : 'Boyanacak bulut. Seçtiğin boyayla boyamak için dokun',
                  button: !_painted,
                  onTap: _painted ? null : _paintAll,
                  child: GestureDetector(
                    key: const ValueKey('cloud-canvas'),
                    excludeFromSemantics: true,
                    behavior: HitTestBehavior.opaque,
                    onPanDown: (d) => _startStroke(d.localPosition),
                    onPanUpdate: (d) => _paintTo(d.localPosition),
                    child: CustomPaint(
                      size: box.biggest,
                      painter: _CloudPainter(
                        dabs: _dabs,
                        dabCount: _dabs.length,
                        brushRadius: _brushRadius,
                        color: target.color,
                        filled: _painted,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );

  Widget _buildPalette() {
    final brush = _brush;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: SoftCard(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              liveRegion: true,
              child: Row(
                children: [
                  _Swatch(color: brush?.color, size: 30),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _tip ??
                          (brush == null
                              ? 'Boya seç. İki boya karışabilir!'
                              : 'Fırçan: ${brush.label}'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (final pot in PaintPot.values)
                  Expanded(
                    child: _PotButton(
                      pot: pot,
                      selected: _pots.contains(pot),
                      onTap: () => _togglePot(pot),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  final Color? color;
  final double size;

  const _Swatch({required this.color, required this.size});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color ?? const Color(0xFFEEEEEE),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black26, width: 2),
        ),
      );
}

class _PotButton extends StatelessWidget {
  final PaintPot pot;
  final bool selected;
  final VoidCallback onTap;

  const _PotButton({
    required this.pot,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '${pot.label} boya',
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('pot-${pot.name}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: pot.color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? AppColors.textColor : Colors.black12,
                    width: selected ? 4 : 2,
                  ),
                ),
                child: selected
                    ? const Icon(
                        Icons.check_rounded,
                        color: AppColors.textColor,
                        size: 28,
                      )
                    : null,
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  pot.label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Verilen alana oturan tombul bulut.
Path cloudPath(Size size) {
  Path oval(double cx, double cy, double rx, double ry) => Path()
    ..addOval(
      Rect.fromCenter(
        center: Offset(cx * size.width, cy * size.height),
        width: rx * 2 * size.width,
        height: ry * 2 * size.height,
      ),
    );
  return [
    oval(0.50, 0.36, 0.22, 0.32),
    oval(0.76, 0.52, 0.20, 0.27),
    oval(0.50, 0.68, 0.36, 0.25),
  ].fold(
    oval(0.24, 0.55, 0.20, 0.28),
    (path, part) => Path.combine(PathOperation.union, path, part),
  );
}

class _CloudPainter extends CustomPainter {
  final List<Offset> dabs;
  final int dabCount;
  final double brushRadius;
  final Color color;
  final bool filled;

  _CloudPainter({
    required this.dabs,
    required this.dabCount,
    required this.brushRadius,
    required this.color,
    required this.filled,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = cloudPath(size);
    canvas.drawShadow(path, Colors.black38, 6, false);
    canvas.drawPath(path, Paint()..color = filled ? color : Colors.white);
    if (!filled) {
      final paint = Paint()..color = color;
      canvas
        ..save()
        ..clipPath(path);
      for (final dab in dabs) {
        canvas.drawCircle(
          dab.scale(size.width, size.height),
          brushRadius,
          paint,
        );
      }
      canvas.restore();
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = const Color(0xFF607D8B),
    );
    _paintFace(canvas, size);
  }

  void _paintFace(Canvas canvas, Size size) {
    final unit = size.shortestSide;
    final center = Offset(size.width * 0.5, size.height * 0.55);
    final ink = Paint()..color = AppColors.textColor;
    for (final side in [-1, 1]) {
      canvas.drawCircle(
        center + Offset(side * unit * 0.13, 0),
        unit * 0.028,
        ink,
      );
      canvas.drawCircle(
        center + Offset(side * unit * 0.21, unit * 0.06),
        unit * 0.035,
        Paint()..color = const Color(0x66FF4081),
      );
    }
    final smile = unit * (filled ? 0.11 : 0.06);
    canvas.drawArc(
      Rect.fromCircle(center: center + Offset(0, unit * 0.03), radius: smile),
      0.15 * pi,
      0.7 * pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = unit * 0.018
        ..color = AppColors.textColor,
    );
  }

  @override
  bool shouldRepaint(_CloudPainter old) =>
      old.dabCount != dabCount ||
      old.color != color ||
      old.filled != filled ||
      old.brushRadius != brushRadius;
}
