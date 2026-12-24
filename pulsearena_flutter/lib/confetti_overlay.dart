import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../shared/theme.dart';

/// A short, non-interactive celebration that respects reduced motion.
class ConfettiOverlay extends StatefulWidget {
  final Widget child;
  final bool enabled;
  const ConfettiOverlay({super.key, required this.child, this.enabled = true});
  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );
  bool _started = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context) || !widget.enabled) {
      _controller.stop();
      _controller.value = 1;
    } else if (!_started) {
      _started = true;
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      IgnorePointer(
        child: RepaintBoundary(
          child: CustomPaint(painter: _ConfettiPainter(_controller)),
        ),
      ),
    ],
  );
}

class _ConfettiPainter extends CustomPainter {
  final Animation<double> animation;
  _ConfettiPainter(this.animation) : super(repaint: animation);
  static const colors = [PA.gold, PA.violet, PA.neon, PA.green, Colors.white];

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    if (t >= 1) return;
    final random = math.Random(42);
    final paint = Paint();
    for (var i = 0; i < 85; i++) {
      final x = random.nextDouble() * size.width;
      final delay = random.nextDouble() * 0.35;
      final speed = 0.75 + random.nextDouble() * 0.6;
      final progress = (t - delay) * speed;
      final drift = random.nextDouble() * 60 + 15;
      final angle = random.nextDouble() * math.pi;
      if (progress < 0 || progress > 1) continue;
      final y = -20 + progress * (size.height + 50);
      paint.color = colors[i % colors.length].withValues(
        alpha: (1 - progress).clamp(0.0, 1.0),
      );
      canvas.save();
      canvas.translate(x + math.sin(progress * 8 + angle) * drift, y);
      canvas.rotate(angle + progress * 8);
      canvas.drawRect(const Rect.fromLTWH(-3, -5, 6, 10), paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.animation != animation;
}
