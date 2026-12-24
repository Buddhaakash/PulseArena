import 'package:material_ui/material_ui.dart';

/// Use the platform's reduced-motion preference for decorative transitions.
Duration motionDuration(BuildContext context, Duration duration) =>
    MediaQuery.maybeOf(context)?.disableAnimations == true
    ? Duration.zero
    : duration;

/// Gives tappable controls a small press response and a desktop hover cue.
class PressFeedback extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final BorderRadius borderRadius;
  const PressFeedback({
    super.key,
    required this.child,
    required this.onTap,
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
  });

  @override
  State<PressFeedback> createState() => _PressFeedbackState();
}

class _PressFeedbackState extends State<PressFeedback> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  void didUpdateWidget(covariant PressFeedback oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.onTap == null) {
      _pressed = false;
      _hovered = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return AnimatedScale(
      scale: reduced || widget.onTap == null
          ? 1
          : _pressed
          ? 0.96
          : _hovered
          ? 1.015
          : 1,
      duration: motionDuration(context, const Duration(milliseconds: 140)),
      curve: Curves.easeOutCubic,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: widget.borderRadius,
          onTap: widget.onTap,
          onHighlightChanged: (value) {
            if (mounted) setState(() => _pressed = value);
          },
          onHover: (value) {
            if (mounted) setState(() => _hovered = value);
          },
          child: widget.child,
        ),
      ),
    );
  }
}
