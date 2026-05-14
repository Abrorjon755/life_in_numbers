import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/theme/theme_colors.dart';
import '../../domain/entities/message_entity.dart';

final class MessageBubbleWidget extends StatelessWidget {
  const MessageBubbleWidget({required this.message, required this.currentUid, super.key});

  final MessageEntity message;
  final String currentUid;

  bool get _isMine => message.senderId == currentUid;

  @override
  Widget build(BuildContext context) {
    final bool mine = _isMine;
    final Alignment align = mine ? .centerRight : .centerLeft;
    final ThemeColors c = context.color;
    final Color bubbleBg = mine ? c.primary.withValues(alpha: .14) : c.cardSurface;
    final Color border = mine ? c.primary.withValues(alpha: .25) : c.grey300.withValues(alpha: .85);
    final String time = DateFormat.Hm(Localizations.localeOf(context).toString()).format(message.createdAt);

    return Padding(
      padding: const .symmetric(vertical: 4, horizontal: 12),
      child: Align(
        alignment: align,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.screenSize.width * 0.76),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: bubbleBg,
              borderRadius: .only(
                topLeft: const .circular(14),
                topRight: const .circular(14),
                bottomLeft: mine ? const .circular(14) : const .circular(4),
                bottomRight: mine ? const .circular(4) : const .circular(14),
              ),
              border: Border.all(color: border),
            ),
            child: Padding(
              padding: const .fromLTRB(12, 8, 12, 6),
              child: Column(
                crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Text(message.text, style: context.textTheme.interW400s14.copyWith(height: 1.35)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: .min,
                    children: [
                      Text(time, style: context.textTheme.interW400s12Grey500),
                      if (mine) ...[
                        const SizedBox(width: 6),
                        Icon(
                          message.seen ? Icons.done_all_rounded : Icons.done_rounded,
                          size: 14,
                          color: message.seen ? c.primary : c.grey400,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
