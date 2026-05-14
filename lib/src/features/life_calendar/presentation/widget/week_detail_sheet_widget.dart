import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/theme_colors.dart';
import '../../domain/entities/week_entry_entity.dart';
import '../../domain/entities/week_mood.dart';

Future<void> showWeekDetailSheet(
  BuildContext context, {
  required int year,
  required int weekNumber,
  WeekEntryEntity? existing,
  required Future<void> Function({required WeekMood mood, required String? note}) onSave,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  backgroundColor: context.color.cardSurface,
  shape: const RoundedRectangleBorder(borderRadius: .vertical(top: .circular(24))),
  builder: (BuildContext ctx) =>
      _WeekDetailBody(year: year, weekNumber: weekNumber, existing: existing, onSave: onSave),
);

Color _moodColor(ThemeColors c, WeekMood m) => switch (m) {
  .productive => c.accentGreen,
  .happy => c.primary,
  .bad => c.accentRed,
  .travel => c.accentAmber,
  .empty => c.grey500,
};

String _weekMoodLabel(AppLocalizations l10n, WeekMood m) => switch (m) {
  .productive => l10n.lifeCalendarMoodProductive,
  .happy => l10n.lifeCalendarMoodHappy,
  .bad => l10n.lifeCalendarMoodHard,
  .travel => l10n.lifeCalendarMoodTravel,
  .empty => l10n.lifeCalendarMoodUntagged,
};

final class _WeekDetailBody extends StatefulWidget {
  const _WeekDetailBody({required this.year, required this.weekNumber, required this.existing, required this.onSave});

  final int year;
  final int weekNumber;
  final WeekEntryEntity? existing;
  final Future<void> Function({required WeekMood mood, required String? note}) onSave;

  @override
  State<_WeekDetailBody> createState() => _WeekDetailBodyState();
}

class _WeekDetailBodyState extends State<_WeekDetailBody> {
  late WeekMood _mood = widget.existing?.mood ?? .empty;
  late final TextEditingController _note = TextEditingController(text: widget.existing?.note ?? '');

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.color;
    final l10n = context.l10n;
    final double bottomPad = MediaQuery.viewInsetsOf(context).bottom + 24;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: const .vertical(top: .circular(24)),
        gradient: LinearGradient(
          colors: [c.primary.withValues(alpha: 0.12), c.cardSurface],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Padding(
        padding: .only(left: 22, right: 22, top: 12, bottom: bottomPad),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: c.grey300.withValues(alpha: 0.85), borderRadius: .circular(999)),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              l10n.lifeCalendarWeekHeader(widget.weekNumber, widget.year),
              style: context.textTheme.sfProDisplayW700s20,
            ),
            const SizedBox(height: 10),
            Text(l10n.lifeCalendarWeekFeelPrompt, style: context.textTheme.interW400s14Grey500.copyWith(height: 1.45)),
            const SizedBox(height: 22),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: .start,
              children: WeekMood.values.map((WeekMood m) {
                final Color tint = _moodColor(c, m);
                final bool selected = _mood == m;
                return Material(
                  color: c.transparent,
                  child: InkWell(
                    onTap: () => setState(() => _mood = m),
                    borderRadius: .circular(999),
                    child: Ink(
                      decoration: BoxDecoration(
                        color: selected ? tint.withValues(alpha: 0.28) : tint.withValues(alpha: 0.12),
                        borderRadius: .circular(999),
                        border: Border.all(
                          color: selected ? tint : tint.withValues(alpha: 0.48),
                          width: selected ? 2 : 1.2,
                        ),
                        boxShadow: [
                          if (selected)
                            BoxShadow(color: tint.withValues(alpha: 0.35), blurRadius: 14, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Padding(
                        padding: const .symmetric(horizontal: 18, vertical: 12),
                        child: Row(
                          mainAxisSize: .min,
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(color: tint, shape: .circle),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _weekMoodLabel(l10n, m),
                              style: context.textTheme.interW600s14.copyWith(color: c.grey950, letterSpacing: 0.2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _note,
              maxLines: 4,
              style: context.textTheme.interW400s16,
              decoration: InputDecoration(
                alignLabelWithHint: true,
                labelText: l10n.lifeCalendarWeekNoteOptional,
                labelStyle: context.textTheme.interW500s14.copyWith(fontSize: 12, fontWeight: .w500, color: c.grey500),
                filled: true,
                fillColor: c.grey60,
                border: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: c.grey300.withValues(alpha: 0.8)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: c.grey300.withValues(alpha: 0.8)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: c.primary, width: 1.5),
                ),
                contentPadding: const .fromLTRB(18, 18, 18, 18),
              ),
            ),
            const SizedBox(height: 26),
            FilledButton(
              onPressed: () async {
                final String t = _note.text.trim();
                await widget.onSave(mood: _mood, note: t.isEmpty ? null : t);
                if (context.mounted) Navigator.of(context).pop();
              },
              style: FilledButton.styleFrom(
                backgroundColor: c.primary,
                padding: const .symmetric(vertical: 16, horizontal: 24),
                shape: RoundedRectangleBorder(borderRadius: .circular(16)),
                elevation: 0,
              ),
              child: Text(l10n.lifeCalendarSaveWeek, style: context.textTheme.interW600s16.copyWith(color: c.white)),
            ),
          ],
        ),
      ),
    );
  }
}
