import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/week_entry_entity.dart';
import '../cubit/life_calendar_cubit.dart';
import '../cubit/life_calendar_cubit_state.dart';
import '../state/life_calendar_screen_state.dart';
import '../widget/week_detail_sheet_widget.dart';
import '../widget/week_grid_widget.dart';

class LifeCalendarScreen extends StatefulWidget {
  const LifeCalendarScreen({super.key});

  @override
  State<LifeCalendarScreen> createState() => _LifeCalendarScreenState();
}

class _LifeCalendarScreenState extends LifeCalendarScreenState {
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.color.scaffoldBackground,
    body: BlocConsumer<LifeCalendarCubit, LifeCalendarCubitState>(
      listenWhen: (LifeCalendarCubitState p, LifeCalendarCubitState c) => p.status != c.status && c.status.isError,
      listener: (BuildContext context, LifeCalendarCubitState state) {
        if (state.errorMessage != null) context.showErrorSnackBar(state.errorMessage!);
      },
      builder: (BuildContext context, LifeCalendarCubitState state) {
        final bool awaitingBootstrap =
            state.birthDate == null && state.errorMessage == null && (state.status.isInitial || state.status.isLoading);
        if (awaitingBootstrap) {
          return const Center(child: CircularProgressIndicator());
        }
        final DateTime? birth = state.birthDate;
        if (birth == null) {
          return Center(child: Text(context.l10n.lifeCalendarBirthDateMissing, style: context.textTheme.interW400s16));
        }
        final c = context.color;
        return SafeArea(
          bottom: false,
          child: Padding(
            padding: const .fromLTRB(18, 8, 18, 0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        c.primary.withValues(alpha: 0.22),
                        c.accentGreen.withValues(alpha: 0.12),
                        c.accentAmber.withValues(alpha: 0.08),
                        c.cardSurface,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      stops: const [0.0, 0.35, 0.65, 1.0],
                    ),
                    borderRadius: .circular(22),
                    border: Border.all(color: c.primary.withValues(alpha: 0.22)),
                    boxShadow: [
                      BoxShadow(color: c.primary.withValues(alpha: 0.08), blurRadius: 24, offset: const Offset(0, 10)),
                    ],
                  ),
                  child: Padding(
                    padding: const .fromLTRB(20, 22, 20, 20),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          crossAxisAlignment: .start,
                          children: [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: c.primary.withValues(alpha: 0.22),
                                shape: .circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: c.accentAmber.withValues(alpha: 0.35),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const .all(12),
                                child: Icon(Icons.calendar_view_month_rounded, color: c.primary, size: 26),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(context.l10n.lifeCalendarTitle, style: context.textTheme.sfProDisplayW900s30),
                                  const SizedBox(height: 12),
                                  Text(
                                    context.l10n.lifeCalendarIntro,
                                    style: context.textTheme.interW400s14Grey500.copyWith(height: 1.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Text(
                          context.l10n.lifeCalendarMoodLegend,
                          style: context.textTheme.interW600s12.copyWith(color: c.grey400),
                        ),
                        const SizedBox(height: 12),
                        const _LegendChips(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: WeekGridWidget(
                    birthDate: birth,
                    entriesByKey: state.entryByYearWeek,
                    onCellTap: (int year, int week) {
                      final String key = '$year-$week';
                      final WeekEntryEntity? existing = state.entryByYearWeek[key];
                      showWeekDetailSheet(
                        context,
                        year: year,
                        weekNumber: week,
                        existing: existing,
                        onSave: ({required mood, required note}) => context.read<LifeCalendarCubit>().saveWeek(
                          year: year,
                          weekNumber: week,
                          mood: mood,
                          note: note,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

final class _LegendChips extends StatelessWidget {
  const _LegendChips();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.color;
    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: [
        _LegendChip(color: c.accentGreen, label: l10n.lifeCalendarMoodProductive),
        _LegendChip(color: c.primary, label: l10n.lifeCalendarMoodHappy),
        _LegendChip(color: c.accentRed, label: l10n.lifeCalendarMoodHard),
        _LegendChip(color: c.accentAmber, label: l10n.lifeCalendarMoodTravel),
        _LegendChip(color: c.grey500.withValues(alpha: 0.65), label: l10n.lifeCalendarMoodEmptyChip),
      ],
    );
  }
}

final class _LegendChip extends StatelessWidget {
  const _LegendChip({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.color;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: .circular(999),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Padding(
        padding: const .symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisSize: .min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: color,
                borderRadius: .circular(4),
                boxShadow: [BoxShadow(color: color.withValues(alpha: 0.45), blurRadius: 6)],
              ),
            ),
            const SizedBox(width: 10),
            Text(label, style: context.textTheme.interW600s12.copyWith(color: c.grey950, letterSpacing: 0.2)),
          ],
        ),
      ),
    );
  }
}
