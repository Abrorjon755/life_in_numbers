import 'dart:async';

import 'package:flutter/material.dart';

import '../../theme/theme_colors.dart';
import '../../theme/theme_data.dart';
import '../../theme/theme_text_style.dart';

enum AppToastVariant { error, success, warning, info }

/// Short-lived overlays from the **top** (replaces SnackBars for app messages).
abstract final class AppToast {
  AppToast._();

  static OverlayEntry? _activeEntry;
  static Timer? _activeTimer;

  static void dismissIfShowing() {
    _activeTimer?.cancel();
    _activeTimer = null;
    _activeEntry?.remove();
    _activeEntry = null;
  }

  /// Picks variant from typical success / error / warning phrases (English + some Russian).
  static AppToastVariant inferVariant(String raw) {
    final String m = raw.trim().toLowerCase();
    if (m.isEmpty) {
      return AppToastVariant.info;
    }

    const List<String> errorHints = <String>[
      'error',
      'fail',
      'failed',
      'invalid',
      'wrong',
      'unable',
      'cannot',
      'could not',
      'couldn\'t',
      'network',
      'timeout',
      'denied',
      'unauthorized',
      'exception',
      'ошибк',
      'неверн',
      'недоступ',
      'отказ',
    ];
    const List<String> successHints = <String>[
      'success',
      'saved',
      'sent',
      'added',
      'created',
      'updated',
      'complete',
      'done',
      'copied',
      'welcome',
      'signed in',
      'logged in',
      'friend request sent',
      'сохран',
      'отправлен',
      'готово',
      'успеш',
    ];
    const List<String> warningHints = <String>[
      'warn',
      'caution',
      'attention',
      'offline',
      'retry later',
      'внимани',
      'осторож',
    ];

    for (final String h in errorHints) {
      if (m.contains(h)) {
        return AppToastVariant.error;
      }
    }
    for (final String h in warningHints) {
      if (m.contains(h)) {
        return AppToastVariant.warning;
      }
    }
    for (final String h in successHints) {
      if (m.contains(h)) {
        return AppToastVariant.success;
      }
    }
    return AppToastVariant.info;
  }

  static void show(
    BuildContext context,
    String message, {
    AppToastVariant? variant,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final String trimmed = message.trim();
    if (trimmed.isEmpty) {
      return;
    }

    final AppToastVariant v = variant ?? inferVariant(trimmed);
    final ThemeData theme = Theme.of(context);
    final ThemeColors colors = theme.appColors;
    final ThemeTextStyles textStyles = theme.appTextStyles;

    final Color accent = switch (v) {
      .error => colors.error,
      .success => colors.success,
      .warning => colors.accentAmber,
      .info => colors.primary,
    };

    final IconData icon = switch (v) {
      .error => Icons.error_outline_rounded,
      .success => Icons.check_circle_outline_rounded,
      .warning => Icons.warning_amber_rounded,
      .info => Icons.info_outline_rounded,
    };

    final OverlayState? overlay = Overlay.maybeOf(context, rootOverlay: true) ?? Overlay.maybeOf(context);
    if (overlay == null) {
      return;
    }

    dismissIfShowing();

    final OverlayEntry entry = OverlayEntry(
      builder: (BuildContext ctx) => Positioned(
        left: 0,
        right: 0,
        top: 0,
        child: Material(
          color: Colors.transparent,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const .fromLTRB(16, 10, 16, 0),
              child: Material(
                elevation: 10,
                shadowColor: Colors.black45,
                color: colors.cardSurface,
                borderRadius: .circular(14),
                child: InkWell(
                  onTap: dismissIfShowing,
                  borderRadius: .circular(14),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: .circular(14),
                      border: Border(left: BorderSide(color: accent, width: 4)),
                    ),
                    child: Padding(
                      padding: const .fromLTRB(10, 10, 6, 10),
                      child: Row(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              borderRadius: .circular(10),
                            ),
                            child: Icon(icon, color: accent, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const .only(top: 6),
                              child: Text(
                                trimmed,
                                style: textStyles.interW500s14.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ),
                          if (actionLabel != null && onAction != null) ...[
                            TextButton(
                              onPressed: () {
                                onAction();
                                dismissIfShowing();
                              },
                              child: Text(actionLabel, style: textStyles.interW600s14.copyWith(color: accent)),
                            ),
                          ],
                          IconButton(
                            visualDensity: .compact,
                            icon: Icon(
                              Icons.close_rounded,
                              size: 20,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                            ),
                            onPressed: dismissIfShowing,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    _activeEntry = entry;
    overlay.insert(entry);

    _activeTimer = Timer(duration, dismissIfShowing);
  }
}

String? snackBarActionLabel(SnackBarAction? action) {
  if (action == null) {
    return null;
  }
  final String label = action.label;
  return label.trim().isEmpty ? null : label;
}
