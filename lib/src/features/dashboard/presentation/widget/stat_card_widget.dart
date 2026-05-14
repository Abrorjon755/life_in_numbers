import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';

final class StatCardWidget extends StatelessWidget {
  const StatCardWidget({
    required this.label,
    required this.valueText,
    required this.icon,
    required this.accentColor,
    super.key,
  });

  final String label;
  final String valueText;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final TextStyle valueStyle = context.textTheme.sfProDisplayW800s36.copyWith(
      color: context.color.white,
      fontSize: 28,
      height: 1.15,
    );

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 12 * (1 - value)), child: child),
      ),
      child: Container(
        padding: const .fromLTRB(14, 14, 14, 12),
        decoration: BoxDecoration(
          color: context.color.cardSurface,
          borderRadius: .circular(16),
          border: Border.all(color: accentColor.withValues(alpha: 0.25)),
        ),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Row(
              children: [
                Icon(icon, color: accentColor, size: 22),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 8),
            FittedBox(
              alignment: .topLeft,
              fit: .scaleDown,
              child: Text(valueText, style: valueStyle, maxLines: 2, overflow: .ellipsis),
            ),
            const SizedBox(height: 4),
            Text(label, style: context.textTheme.interW400s12Grey500, maxLines: 2, overflow: .ellipsis),
          ],
        ),
      ),
    );
  }
}
