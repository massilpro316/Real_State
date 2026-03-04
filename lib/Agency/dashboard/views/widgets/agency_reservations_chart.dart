import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';

class AgencyReservationsChart extends StatelessWidget {
  const AgencyReservationsChart({super.key, required this.reservations});

  final List<Reservation> reservations;

  @override
  Widget build(BuildContext context) {
    final data = _buildMonthlyData(reservations);
    final maxY = data
            .expand((d) => [d.confirmed.toDouble(), d.pending.toDouble()])
            .fold(0.0, (a, b) => a > b ? a : b) +
        1;

    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
      ),
      height: 200,
      child: BarChart(
        BarChartData(
          maxY: maxY < 3 ? 3 : maxY,
          barGroups: List.generate(data.length, (i) {
            return BarChartGroupData(
              x: i,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: data[i].confirmed.toDouble(),
                  color: context.primary,
                  width: 10,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXS),
                ),
                BarChartRodData(
                  toY: data[i].pending.toDouble(),
                  color: context.tertiary,
                  width: 10,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXS),
                ),
              ],
            );
          }),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: 1,
                getTitlesWidget: (value, _) => Text(
                  value.toInt().toString(),
                  style: context.bodySmall?.copyWith(
                    color: context.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  final i = value.toInt();
                  if (i < 0 || i >= data.length) return const SizedBox();
                  return Padding(
                    padding: EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(
                      data[i].label,
                      style: context.bodySmall?.copyWith(
                        color: context.onSurfaceVariant,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          gridData: FlGridData(
            show: true,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (_) => FlLine(
              color: context.outlineVariant,
              strokeWidth: 0.8,
            ),
            drawVerticalLine: false,
          ),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }

  List<_MonthData> _buildMonthlyData(List<Reservation> reservations) {
    final now = DateTime.now();
    const monthLabels = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];

    return List.generate(6, (i) {
      final month = DateTime(now.year, now.month - 5 + i);
      final label = monthLabels[month.month - 1];

      final inMonth = reservations.where((r) =>
          r.requestedDate.year == month.year &&
          r.requestedDate.month == month.month);

      final confirmed =
          inMonth.where((r) => r.status == ReservationStatus.confirmed).length;
      final pending =
          inMonth.where((r) => r.status == ReservationStatus.pending).length;

      return _MonthData(label: label, confirmed: confirmed, pending: pending);
    });
  }
}

class _MonthData {
  final String label;
  final int confirmed;
  final int pending;
  const _MonthData({
    required this.label,
    required this.confirmed,
    required this.pending,
  });
}
