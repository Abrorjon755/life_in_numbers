import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';

final class ChatInputWidget extends StatelessWidget {
  const ChatInputWidget({required this.controller, required this.enabled, required this.onSend, super.key});

  final TextEditingController controller;
  final bool enabled;
  final VoidCallback onSend;

  void _submit() => onSend();

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder outline = OutlineInputBorder(
      borderRadius: .circular(18),
      borderSide: BorderSide(color: context.color.grey300.withValues(alpha: .9)),
    );
    return Material(
      elevation: 0,
      color: context.color.cardSurface,
      child: Padding(
        padding: .fromLTRB(12, 6, 6, MediaQuery.paddingOf(context).bottom + 8),
        child: Row(
          crossAxisAlignment: .end,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                enabled: enabled,
                minLines: 1,
                maxLines: 5,
                textInputAction: .send,
                onSubmitted: (_) {
                  if (enabled) _submit();
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: context.color.grey60,
                  hintText: context.l10n.chatInputHint,
                  hintStyle: context.textTheme.interW400s14Grey500,
                  contentPadding: const .symmetric(horizontal: 16, vertical: 10),
                  border: outline,
                  enabledBorder: outline,
                  focusedBorder: outline,
                ),
                style: context.textTheme.interW400s14,
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              tooltip: context.l10n.chatSendTooltip,
              onPressed: enabled ? _submit : null,
              icon: Icon(Icons.send_rounded, color: context.color.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
