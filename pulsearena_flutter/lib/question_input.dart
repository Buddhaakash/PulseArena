import 'package:material_ui/material_ui.dart';

import '../shared/interactions.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class QuestionInput extends StatelessWidget {
  final List<String> options;
  final int? selected;
  final int? correctIndex;
  final ValueChanged<int> onSelected;

  const QuestionInput({
    super.key,
    required this.options,
    required this.selected,
    required this.correctIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < options.length; i++) ...[
          FadeSlideIn(
            key: ValueKey('opt-$i-${options[i]}'),
            delayMs: 120 + i * 70,
            child: _tile(context, i),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _tile(BuildContext context, int i) {
    Color fill = PA.card;
    Color border = PA.purple.withAlpha(100);
    final isSelected = selected == i;
    final isCorrect = correctIndex == i;
    if (isSelected && correctIndex == null) {
      fill = PA.purple.withAlpha(110);
      border = PA.neon;
    }
    if (correctIndex != null) {
      if (i == correctIndex) {
        fill = PA.green;
        border = PA.green;
      } else if (i == selected) {
        fill = PA.red;
        border = PA.red;
      }
    }
    return Semantics(
      selected: isSelected,
      child: PressFeedback(
        onTap: selected == null ? () => onSelected(i) : null,
        child: AnimatedContainer(
          duration: motionDuration(context, const Duration(milliseconds: 250)),
          curve: Curves.easeOut,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${String.fromCharCode(65 + i)}.  ${options[i]}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: correctIndex != null && (isCorrect || isSelected)
                        ? PA.bg
                        : Colors.white,
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: motionDuration(
                  context,
                  const Duration(milliseconds: 220),
                ),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: isCorrect
                    ? const Icon(
                        Icons.check_circle,
                        key: ValueKey('correct'),
                        color: PA.bg,
                      )
                    : isSelected && correctIndex != null
                    ? const Icon(
                        Icons.cancel,
                        key: ValueKey('wrong'),
                        color: PA.bg,
                      )
                    : const SizedBox.shrink(key: ValueKey('empty')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
