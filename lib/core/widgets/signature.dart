import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../app_colors.dart';

/// 0-1 arası noktalardan oluşan imzayı bulunduğu alana çizer.
class SignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;

  const SignaturePainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.navy
      ..strokeWidth = (size.width / 90).clamp(1.5, 4)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    Offset scaled(Offset p) => Offset(p.dx * size.width, p.dy * size.height);
    for (final stroke in strokes) {
      if (stroke.length == 1) {
        canvas.drawCircle(scaled(stroke.first), paint.strokeWidth / 2,
            Paint()..color = AppColors.navy);
        continue;
      }
      final path = Path()
        ..moveTo(scaled(stroke.first).dx, scaled(stroke.first).dy);
      for (final point in stroke.skip(1)) {
        path.lineTo(scaled(point).dx, scaled(point).dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  // Çizim sürerken aynı liste büyüdüğünden her karede yenilenir.
  @override
  bool shouldRepaint(SignaturePainter old) => true;
}

/// Parmakla imza alanı. Sayfa kaydırılabilir olsa da dokunuşu hemen sahiplenir.
class SignaturePad extends StatefulWidget {
  static const aspectRatio = 2.4;
  static const _maxPoints = 1500;

  final List<List<Offset>> initial;
  final ValueChanged<List<List<Offset>>> onChanged;

  const SignaturePad({
    super.key,
    required this.initial,
    required this.onChanged,
  });

  @override
  State<SignaturePad> createState() => _SignaturePadState();
}

class _SignaturePadState extends State<SignaturePad> {
  late final List<List<Offset>> _strokes = [
    for (final stroke in widget.initial) [...stroke],
  ];

  int get _pointCount =>
      _strokes.fold(0, (count, stroke) => count + stroke.length);

  void _add(Offset local, Size size, {required bool newStroke}) {
    if (_pointCount >= SignaturePad._maxPoints) return;
    final point = Offset(
      (local.dx / size.width).clamp(0, 1).toDouble(),
      (local.dy / size.height).clamp(0, 1).toDouble(),
    );
    setState(() {
      if (newStroke || _strokes.isEmpty) {
        _strokes.add([point]);
      } else {
        _strokes.last.add(point);
      }
    });
  }

  void _clear() {
    setState(_strokes.clear);
    widget.onChanged(const []);
  }

  @override
  Widget build(BuildContext context) => Column(
        children: [
          AspectRatio(
            aspectRatio: SignaturePad.aspectRatio,
            child: LayoutBuilder(builder: (context, constraints) {
              final size = constraints.biggest;
              return Semantics(
                label: 'İmza alanı. İmza atmak isteğe bağlıdır.',
                child: RawGestureDetector(
                  gestures: {
                    EagerGestureRecognizer:
                        GestureRecognizerFactoryWithHandlers<
                            EagerGestureRecognizer>(
                      EagerGestureRecognizer.new,
                      (_) {},
                    ),
                  },
                  child: Listener(
                    behavior: HitTestBehavior.opaque,
                    onPointerDown: (e) =>
                        _add(e.localPosition, size, newStroke: true),
                    onPointerMove: (e) =>
                        _add(e.localPosition, size, newStroke: false),
                    onPointerUp: (_) => widget.onChanged(_strokes),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.navy, width: 2),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          if (_strokes.isEmpty)
                            const Center(
                              child: ExcludeSemantics(
                                child: Text(
                                  '✍️ Parmağınla imzala',
                                  style: TextStyle(
                                      fontSize: 16, color: AppColors.mutedText),
                                ),
                              ),
                            ),
                          CustomPaint(painter: SignaturePainter(_strokes)),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          if (_strokes.isNotEmpty)
            TextButton.icon(
              onPressed: _clear,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('İmzayı temizle'),
            ),
        ],
      );
}
