import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';

final class BirthDatePickerWidget extends StatelessWidget {
  const BirthDatePickerWidget({required this.initialDate, required this.onChanged, super.key});

  final DateTime initialDate;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) => Material(
    color: context.color.cardSurface,
    borderRadius: .circular(16),
    child: CalendarDatePicker(
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: .now(),
      onDateChanged: onChanged,
    ),
  );
}
