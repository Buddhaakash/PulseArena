import 'package:material_ui/material_ui.dart';

import '../models/pulse_state.dart';
import '../shared/interactions.dart';
import '../shared/theme.dart';

/// Live vote distribution, shared by the participant and projector views.
class PulseResultsChart extends StatelessWidget {
  final PulseState pulse;
  const PulseResultsChart({super.key, required this.pulse});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      if (pulse.isMood) ...[
        Text(
          'Crowd meter · ${pulse.totalVotes} reactions',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Semantics(
          label: 'Crowd mood',
          value: pulse.totalVotes == 0
              ? 'No reactions yet'
              : '${(pulse.moodLevel * 100).round()} percent positive',
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: pulse.moodLevel),
            duration: motionDuration(
              context,
              const Duration(milliseconds: 350),
            ),
            builder: (_, value, __) => LinearProgressIndicator(
              value: value,
              minHeight: 14,
              color: PA.green,
              backgroundColor: PA.card,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
      for (var i = 0; i < pulse.options.length; i++) ...[
        Text('${pulse.options[i]}  ·  ${pulse.counts[i]}'),
        const SizedBox(height: 6),
        TweenAnimationBuilder<double>(
          tween: Tween(
            begin: 0,
            end: pulse.totalVotes == 0 ? 0 : pulse.counts[i] / pulse.totalVotes,
          ),
          duration: motionDuration(context, const Duration(milliseconds: 350)),
          builder: (_, value, __) => LinearProgressIndicator(
            value: value,
            minHeight: 8,
            color: PA.violet,
            backgroundColor: PA.card,
          ),
        ),
        const SizedBox(height: 12),
      ],
    ],
  );
}
