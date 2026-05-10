import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../models/admin_dashboard_models.dart';
import '../../../widgets/admin/admin_section_card.dart';

class RevenueAnalyticsCard extends StatelessWidget {
  final List<RevenuePoint> points;

  const RevenueAnalyticsCard({
    super.key,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return AdminSectionCard(
      title: 'Revenue analytics',
      subtitle: 'Monthly revenue and booking demand across DiagFleet operations',
      trailing: SegmentedButton<String>(
        segments: const [
          ButtonSegment(value: 'revenue', label: Text('Revenue')),
          ButtonSegment(value: 'bookings', label: Text('Bookings')),
        ],
        selected: const {'revenue'},
        onSelectionChanged: (_) {},
      ),
      child: SizedBox(
        height: 280,
        child: LineChart(
          LineChartData(
            minY: 0,
            gridData: FlGridData(
              drawVerticalLine: false,
              getDrawingHorizontalLine: (_) => const FlLine(
                color: Color(0xFFE2E8F0),
                strokeWidth: 1,
              ),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 44,
                  getTitlesWidget: (value, meta) => Text(
                    value == 0 ? '' : '${value.toInt()}L',
                    style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                  ),
                ),
              ),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 || index >= points.length) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(points[index].label, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                    );
                  },
                ),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: [
                  for (var i = 0; i < points.length; i++) FlSpot(i.toDouble(), points[i].revenue),
                ],
                color: const Color(0xFF2563EB),
                isCurved: true,
                barWidth: 4,
                dotData: const FlDotData(show: false),
                belowBarData: BarAreaData(
                  show: true,
                  color: const Color(0xFF2563EB).withValues(alpha: 0.10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
