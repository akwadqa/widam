import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';

/// Heart outline that beats and is filled by a rising and falling wave.
/// Stays still, half filled, when the system asks to reduce motion.
class HomeBodySignOffHeart extends StatefulWidget {
  const HomeBodySignOffHeart({super.key, this.width = 40});

  final double width;

  @override
  State<HomeBodySignOffHeart> createState() => _HomeBodySignOffHeartState();
}

class _HomeBodySignOffHeartState extends State<HomeBodySignOffHeart>
    with TickerProviderStateMixin {
  static const Duration _beatDuration = Duration(milliseconds: 1600);

  /// One way of the wave; it repeats in reverse, so a full cycle is twice it.
  static const Duration _waveDuration = Duration(milliseconds: 1200);

  /// Wave level shown when animations are disabled.
  static const double _stillWaveLevel = 0.5;

  /// Scale pivot: horizontal center, 60% of the height.
  static const Alignment _beatPivot = Alignment(0, 0.2);

  late final AnimationController _beatController =
      AnimationController(vsync: this, duration: _beatDuration);
  late final AnimationController _waveController =
      AnimationController(vsync: this, duration: _waveDuration);

  /// 1 → 1.18 → 0.96 → 1.1 → 1, then rests until the cycle ends.
  late final Animation<double> _beat = TweenSequence<double>([
    _beatStep(1.0, 1.18),
    _beatStep(1.18, 0.96),
    _beatStep(0.96, 1.10),
    _beatStep(1.10, 1.0),
    TweenSequenceItem(tween: ConstantTween(1.0), weight: 52),
  ]).animate(_beatController);

  static TweenSequenceItem<double> _beatStep(double begin, double end) =>
      TweenSequenceItem(
        tween: Tween(begin: begin, end: end)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 12,
      );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _beatController.stop();
      _waveController
        ..stop()
        ..value = _stillWaveLevel;
      return;
    }
    if (!_beatController.isAnimating) _beatController.repeat();
    if (!_waveController.isAnimating) _waveController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _beatController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = Size(widget.width, widget.width * _HeartPainter.aspectRatio);
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: Listenable.merge([_beatController, _waveController]),
        builder: (context, _) => Transform.scale(
          scale: _beat.value,
          alignment: _beatPivot,
          child: CustomPaint(
            size: size,
            painter: _HeartPainter(
              waveLevel: _waveController.value,
              color: AppColors.red,
            ),
          ),
        ),
      ),
    );
  }
}

/// Paints the heart in a 40×36 box (the original SVG view box) scaled to
/// the given size: the wave clipped to the heart, then the outline.
class _HeartPainter extends CustomPainter {
  _HeartPainter({required this.waveLevel, required this.color});

  /// 0 = lowest wave, 1 = highest.
  final double waveLevel;
  final Color color;

  static const double _viewWidth = 40;
  static const double _viewHeight = 36;
  static const double aspectRatio = _viewHeight / _viewWidth;

  static const double _lowWaveY = 22;
  static const double _highWaveY = 14;
  static const double _waveControlY = 18;
  static const double _strokeWidth = 3;

  static final Path _heart = Path()
    ..moveTo(20, 33)
    ..cubicTo(9, 25, 3, 19, 3, 11.5)
    ..cubicTo(3, 6.8, 6.8, 3, 11.5, 3)
    ..cubicTo(14.9, 3, 17.9, 5, 20, 8)
    ..cubicTo(22.1, 5, 25.1, 3, 28.5, 3)
    ..cubicTo(33.2, 3, 37, 6.8, 37, 11.5)
    ..cubicTo(37, 19, 31, 25, 20, 33)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / _viewWidth, size.height / _viewHeight);

    final y = _lowWaveY + (_highWaveY - _lowWaveY) * waveLevel;
    const halfWidth = _viewWidth / 2;
    final wave = Path()
      ..moveTo(0, y)
      ..quadraticBezierTo(halfWidth / 2, _waveControlY, halfWidth, y)
      // Mirrors the first control point so the wave keeps going smoothly.
      ..quadraticBezierTo(
          halfWidth * 1.5, 2 * y - _waveControlY, _viewWidth, y)
      ..lineTo(_viewWidth, _viewHeight)
      ..lineTo(0, _viewHeight)
      ..close();

    canvas
      ..save()
      ..clipPath(_heart)
      ..drawPath(wave, Paint()..color = color)
      ..restore()
      ..drawPath(
        _heart,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = _strokeWidth
          ..strokeJoin = StrokeJoin.round
          ..color = color,
      );
  }

  @override
  bool shouldRepaint(_HeartPainter oldDelegate) =>
      oldDelegate.waveLevel != waveLevel || oldDelegate.color != color;
}
