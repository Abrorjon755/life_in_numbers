import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/theme/theme_colors.dart';
import '../../domain/entities/chat_entity.dart';
import 'chat_time_format.dart';

final class ChatTileWidget extends StatelessWidget {
  const ChatTileWidget({required this.chat, required this.onTap, super.key});

  final ChatEntity chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeColors c = context.color;
    final String time = chatPreviewTimeLabel(context, chat.lastMessageTimestamp);
    final bool hasUnread = chat.unreadCount > 0;

    return Material(
      color: context.color.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const .symmetric(horizontal: 16, vertical: 10),
          child: Row(
            crossAxisAlignment: .start,
            children: [
              _Avatar(otherPhotoUrl: chat.otherPhotoUrl, label: chat.otherDisplayName, otherUid: chat.otherUid),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            chat.otherDisplayName,
                            style: context.textTheme.interW600s14.copyWith(color: c.grey950),
                            maxLines: 1,
                            overflow: .ellipsis,
                          ),
                        ),
                        if (time.isNotEmpty)
                          Text(time, style: context.textTheme.interW400s12Grey500.copyWith(fontSize: 11)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            chat.lastMessage ?? '',
                            style: context.textTheme.interW400s14Grey500.copyWith(
                              fontSize: 13,
                              color: hasUnread ? c.grey950 : c.grey500,
                              fontWeight: hasUnread ? FontWeight.w600 : FontWeight.w400,
                            ),
                            maxLines: 2,
                            overflow: .ellipsis,
                          ),
                        ),
                        if (hasUnread) ...[
                          const SizedBox(width: 8),
                          DecoratedBox(
                            decoration: BoxDecoration(color: c.primary, borderRadius: .circular(12)),
                            child: Padding(
                              padding: const .symmetric(horizontal: 8, vertical: 2),
                              child: Text(
                                context.l10n.chatUnreadBadge(chat.unreadCount.toDouble()),
                                style: context.textTheme.interW600s14White.copyWith(fontSize: 11),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _Avatar extends StatelessWidget {
  const _Avatar({required this.otherPhotoUrl, required this.label, required this.otherUid});

  final String? otherPhotoUrl;
  final String label;
  final String otherUid;

  static String _cap(String word) => word.isEmpty ? '' : String.fromCharCode(word.runes.first).toUpperCase();

  static String initials(String seedText, String uid) {
    final String trimmed = seedText.trim();
    final List<String> parts = trimmed.split(RegExp(r'\s+')).where((String p) => p.isNotEmpty).toList();
    if (parts.isEmpty) {
      if (uid.isEmpty) {
        return '?';
      }
      final String u = uid.length >= 2 ? uid.substring(0, 2) : uid.substring(0, 1);
      return u.toUpperCase();
    }
    if (parts.length >= 2) {
      return '${_cap(parts.first)}${_cap(parts[1])}'.toUpperCase();
    }
    return _cap(parts.first);
  }

  @override
  Widget build(BuildContext context) {
    final String url = otherPhotoUrl?.trim() ?? '';
    if (url.isNotEmpty) {
      return ClipOval(
        child: CachedNetworkImage(
          imageUrl: url,
          width: 52,
          height: 52,
          fit: .cover,
          placeholder: (_, _) => const SizedBox(width: 52, height: 52, child: CircularProgressIndicator.adaptive()),
          errorWidget: (_, _, _) => CircleAvatar(radius: 26, child: Text(initials(label, otherUid))),
        ),
      );
    }
    return CircleAvatar(
      radius: 26,
      backgroundColor: context.color.grey60,
      child: Text(
        initials(label, otherUid),
        style: context.textTheme.interW600s14.copyWith(color: context.color.grey950),
      ),
    );
  }
}
