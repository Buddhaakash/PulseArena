import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'interactions.dart';
import 'theme.dart';

class PulseBackground extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  const PulseBackground({super.key, required this.child, this.appBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: appBar,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E0B4A), PA.bg],
          ),
        ),
        child: SafeArea(child: child),
      ),
    );
  }
}

// Logo with a gentle pulse.
class PulseLogo extends StatefulWidget {
  final double size;
  const PulseLogo({super.key, this.size = 100});

  @override
  State<PulseLogo> createState() => _PulseLogoState();
}

class _PulseLogoState extends State<PulseLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
      _c.value = 0.5;
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ScaleTransition(
          scale: Tween<double>(
            begin: 0.95,
            end: 1.08,
          ).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
          child: Icon(
            Icons.bolt,
            size: widget.size,
            color: PA.neon,
            shadows: const [Shadow(color: PA.violet, blurRadius: 30)],
          ),
        ),
        Text(
          'PulseArena',
          style: TextStyle(
            fontSize: widget.size * 0.4,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

// Fades and slides its child in, optionally after a delay.
class FadeSlideIn extends StatefulWidget {
  final Widget child;
  final int delayMs;
  const FadeSlideIn({super.key, required this.child, this.delayMs = 0});

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
  );
  Timer? _delay;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _delay?.cancel();
      _started = true;
      _c.value = 1;
    } else if (!_started) {
      _started = true;
      _delay = Timer(Duration(milliseconds: widget.delayMs), () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _delay?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curved = _c.drive(CurveTween(curve: Curves.easeOutCubic));
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.12),
          end: Offset.zero,
        ).animate(curved),
        child: widget.child,
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  const GradientButton({super.key, required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: motionDuration(context, const Duration(milliseconds: 200)),
      opacity: onPressed == null ? 0.5 : 1,
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: PressFeedback(
          onTap: onPressed,
          child: Ink(
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [PA.purple, PA.violet]),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PulseCard extends StatelessWidget {
  final Widget child;
  const PulseCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: PA.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: PA.purple.withAlpha(120)),
      ),
      child: child,
    );
  }
}
