import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/milestone_entity.dart';
import 'milestone_category_l10n.dart';
import 'milestone_icons.dart';

final class MilestoneCardWidget extends StatelessWidget {
  const MilestoneCardWidget({required this.milestone, this.onDelete, super.key});

  final MilestoneEntity milestone;

  /// When null (e.g. a friend's milestones), delete control is hidden.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final String? description = milestone.description;
    final String locale = Localizations.localeOf(context).toString();
    final String dateLabel = DateFormat.yMMMd(locale).format(milestone.date);
    final String metaLine = '${milestone.category.localize(context.l10n)} · $dateLabel';

    return Material(
      color: context.color.cardSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(16),
        side: BorderSide(color: context.color.grey300.withValues(alpha: .82)),
      ),
      child: Padding(
        padding: const .fromLTRB(14, 14, 8, 14),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(color: context.color.grey60, borderRadius: .circular(12)),
              child: Padding(
                padding: const .all(10),
                child: Icon(milestoneIconData(milestone.iconName), color: context.color.primary, size: 24),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(milestone.title, style: context.textTheme.interW600s16, maxLines: 3, overflow: .ellipsis),
                  const SizedBox(height: 6),
                  Text(metaLine, style: context.textTheme.interW400s12Grey500, maxLines: 2, overflow: .ellipsis),
                  if (description != null && description.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      description,
                      style: context.textTheme.interW400s14Grey500.copyWith(height: 1.35),
                      maxLines: 5,
                      overflow: .ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            if (onDelete != null) ...[
              const SizedBox(width: 4),
              IconButton(
                visualDensity: .compact,
                tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.delete_outline_rounded),
                color: context.color.grey500,
                style: IconButton.styleFrom(highlightColor: context.color.error.withValues(alpha: .12)),
                onPressed: onDelete,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
