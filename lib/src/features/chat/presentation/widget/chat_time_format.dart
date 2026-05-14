import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';

String chatPreviewTimeLabel(BuildContext context, DateTime? at) {
  if (at == null) {
    return '';
  }
  final DateTime now = .now();
  final DateTime today = DateTime(now.year, now.month, now.day);
  final DateTime day = DateTime(at.year, at.month, at.day);
  final AppLocalizations l10n = context.l10n;
  if (day == today) {
    final Duration delta = now.difference(at);
    if (delta.inMinutes < 1) {
      return l10n.chatTimeJustNow;
    }
    return DateFormat.Hm(Localizations.localeOf(context).toString()).format(at);
  }
  final DateTime yesterday = today.subtract(const Duration(days: 1));
  if (day == yesterday) {
    return l10n.chatTimeYesterday;
  }
  return DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(at);
}
