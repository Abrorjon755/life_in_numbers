import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';

final class LifeProgressWidget extends StatelessWidget {
  const LifeProgressWidget({required this.progressPercent, super.key});

  final double progressPercent;

  @override
  Widget build(BuildContext context) {
    final double clamped = progressPercent.clamp(0, 100);
    final l10n = context.l10n;
    return Container(
      padding: const .all(20),
      decoration: BoxDecoration(color: context.color.cardSurface, borderRadius: .circular(20)),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(l10n.dashboardStatLifeProgressPercent, style: context.textTheme.interW500s14Grey500),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: .circular(8),
            child: LinearProgressIndicator(
              value: clamped / 100,
              minHeight: 10,
              backgroundColor: context.color.progressTrack,
              color: context.color.progressFill,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.dashboardLifeProgressSubtitle(clamped.toStringAsFixed(3)),
            style: context.textTheme.interW400s12Grey500,
          ),
        ],
      ),
    );
  }
}
