import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/week_entry_entity.dart';
import '../../domain/entities/week_mood.dart';

typedef WeekGridStyle = ({
  Color productive,
  Color happy,
  Color bad,
  Color travel,
  Color empty,
  Color future,
  Color before,
  Color border,
  Color yearLabel,
});

final class WeekGridPainter extends CustomPainter {
  WeekGridPainter({
    required this.birthDate,
    required this.now,
    required this.entriesByKey,
    required this.rows,
    required this.cols,
    required this.style,
    required this.cellSize,
    required this.gap,
    required this.labelWidth,
  });

  final DateTime birthDate;
  final DateTime now;
  final Map<String, WeekEntryEntity> entriesByKey;
  final int rows;
  final int cols;
  final WeekGridStyle style;
  final double cellSize;
  final double gap;
  final double labelWidth;

  static final Paint _fillPaint = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    final DateTime birthDay = DateTime(birthDate.year, birthDate.month, birthDate.day);
    final int startYear = birthDay.year;
    final double rowStride = cellSize + gap;
    final TextPainter yearTp = TextPainter(textDirection: .ltr);
    try {
      for (int r = 0; r < rows; r++) {
        final int year = startYear + r;
        yearTp.text = TextSpan(
          text: '$year',
          style: TextStyle(color: style.yearLabel, fontSize: 10, fontWeight: .w600, height: 1),
        );
        yearTp.layout();
        yearTp.paint(canvas, Offset(2, r * rowStride + cellSize / 2 - yearTp.height / 2));

        for (int c = 0; c < cols; c++) {
          final int week = c + 1;
          final Rect rect = .fromLTWH(labelWidth + c * rowStride, r * rowStride, cellSize, cellSize);
          final String key = '$year-$week';
          final WeekEntryEntity? entry = entriesByKey[key];

          final DateTime approxStart = DateTime(year, 1, 1).add(Duration(days: (week - 1) * 7));
          final DateTime approxEnd = approxStart.add(const Duration(days: 7));

          final Color fill;
          if (approxEnd.isBefore(birthDay)) {
            fill = style.before;
          } else if (approxStart.isAfter(now)) {
            fill = style.future;
          } else {
            fill = switch (entry?.mood ?? WeekMood.empty) {
              .productive => style.productive,
              .happy => style.happy,
              .bad => style.bad,
              .travel => style.travel,
              .empty => style.empty,
            };
          }

          _fillPaint.color = fill;
          final RRect rr = .fromRectAndRadius(rect, const .circular(2.5));
          canvas.drawRRect(rr, _fillPaint);
        }
      }
    } finally {
      yearTp.dispose();
    }
  }

  @override
  bool shouldRepaint(covariant WeekGridPainter oldDelegate) =>
      oldDelegate.birthDate != birthDate ||
      oldDelegate.now != now ||
      oldDelegate.entriesByKey != entriesByKey ||
      oldDelegate.rows != rows ||
      oldDelegate.cols != cols ||
      oldDelegate.style != style ||
      oldDelegate.cellSize != cellSize ||
      oldDelegate.gap != gap ||
      oldDelegate.labelWidth != labelWidth;
}

final class WeekGridWidget extends StatefulWidget {
  const WeekGridWidget({required this.birthDate, required this.entriesByKey, required this.onCellTap, super.key});

  final DateTime birthDate;
  final Map<String, WeekEntryEntity> entriesByKey;
  final void Function(int year, int week) onCellTap;

  static const int kCols = 52;
  static const int kRows = 80;

  @override
  State<WeekGridWidget> createState() => _WeekGridWidgetState();
}

final class _WeekGridWidgetState extends State<WeekGridWidget> with WidgetsBindingObserver {
  DateTime _now = .now();
  Timer? _clockTimer;

  static const double _cellSize = 5;
  static const double _gap = 1;
  static const double _labelWidth = 36;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _clockTimer = Timer.periodic(const Duration(minutes: 5), (_) => _bumpNow());
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == .resumed) {
      _bumpNow();
    }
  }

  void _bumpNow() {
    final DateTime n = .now();
    if (!mounted) return;
    if ((n.difference(_now).inMinutes).abs() >= 1 || n.day != _now.day) {
      setState(() => _now = n);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.color;
    final Color emptyTint = Color.lerp(c.primary, c.grey500, 0.42)!.withValues(alpha: 0.62);
    final Color futureTint = Color.lerp(c.primary, c.cardSurfaceSecondary, 0.38)!.withValues(alpha: 0.5);
    final WeekGridStyle style = (
      productive: c.accentGreen,
      happy: c.primary,
      bad: c.accentRed,
      travel: c.accentAmber,
      empty: emptyTint,
      future: futureTint,
      before: c.transparent,
      border: c.grey400,
      yearLabel: c.grey950,
    );

    final double width = _labelWidth + WeekGridWidget.kCols * (_cellSize + _gap);
    final double height = WeekGridWidget.kRows * (_cellSize + _gap);

    return SingleChildScrollView(
      scrollDirection: .horizontal,
      primary: false,
      physics: const ClampingScrollPhysics(),
      child: SingleChildScrollView(
        primary: false,
        physics: const ClampingScrollPhysics(),
        child: RepaintBoundary(
          child: SizedBox(
            width: width,
            height: height,
            child: GestureDetector(
              behavior: .opaque,
              onTapUp: (TapUpDetails d) {
                final Offset local = d.localPosition;
                if (local.dx < _labelWidth) return;
                final int col = ((local.dx - _labelWidth) / (_cellSize + _gap)).floor();
                final int row = (local.dy / (_cellSize + _gap)).floor();
                if (col < 0 || col >= WeekGridWidget.kCols || row < 0 || row >= WeekGridWidget.kRows) {
                  return;
                }
                final int year = widget.birthDate.year + row;
                final int week = col + 1;
                widget.onCellTap(year, week);
              },
              child: CustomPaint(
                size: Size(width, height),
                isComplex: true,
                willChange: false,
                painter: WeekGridPainter(
                  birthDate: widget.birthDate,
                  now: _now,
                  entriesByKey: widget.entriesByKey,
                  rows: WeekGridWidget.kRows,
                  cols: WeekGridWidget.kCols,
                  style: style,
                  cellSize: _cellSize,
                  gap: _gap,
                  labelWidth: _labelWidth,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
