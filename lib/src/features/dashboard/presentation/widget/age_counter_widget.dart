import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/life_stats_entity.dart';

final class AgeCounterWidget extends StatelessWidget {
  const AgeCounterWidget({required this.stats, required this.headline, super.key});

  final LifeStatsEntity stats;
  final String headline;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final String yearsStr = stats.totalYearsPrecise.toStringAsFixed(2);
    final String weeksStr = stats.totalWeeksPrecise.toStringAsFixed(3);
    final String daysStr = stats.totalDaysPrecise.toStringAsFixed(2);
    final String hoursStr = stats.totalHoursPrecise.toStringAsFixed(2);
    final String minutesStr = stats.totalMinutesPrecise.toStringAsFixed(2);
    final String secondsStr = stats.totalSecondsPrecise.toStringAsFixed(1);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(headline, style: context.textTheme.interW500s14Grey500),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: .baseline,
          textBaseline: .alphabetic,
          children: [
            Text(yearsStr, style: context.textTheme.sfProDisplayW900s48),
            const SizedBox(width: 4),
            Padding(
              padding: const .only(top: 8),
              child: Text(
                l10n.ageCounterYearsShort,
                style: context.textTheme.interW600s14.copyWith(color: context.color.primary),
              ),
            ),
            const SizedBox(width: 12),
            Text('${stats.calendarMonths}', style: context.textTheme.sfProDisplayW800s36),
            const SizedBox(width: 4),
            Padding(
              padding: const .only(top: 12),
              child: Text(
                l10n.ageCounterMonthsShort,
                style: context.textTheme.interW600s14.copyWith(color: context.color.grey500),
              ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const .only(top: 14),
              child: Text(l10n.ageCounterCalendarNote, style: context.textTheme.interW400s12Grey500),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.ageCounterSinceBirthdayLine(stats.calendarYears, stats.calendarMonths),
          style: context.textTheme.interW400s12Grey500,
        ),
        const SizedBox(height: 8),
        Text(
          '$weeksStr w · $daysStr d · $hoursStr h · $minutesStr min · $secondsStr s',
          style: context.textTheme.interW400s14Grey500,
        ),
      ],
    );
  }
}
