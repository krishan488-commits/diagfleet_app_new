import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../models/admin_dashboard_models.dart';
import '../../../widgets/admin/admin_section_card.dart';

class StatePerformanceCard extends StatelessWidget {
  final List<StatePerformance> states;

  const StatePerformanceCard({
    super.key,
    required this.states,
  });

  @override
  Widget build(BuildContext context) {
    return AdminSectionCard(
      title: 'State performance',
      subtitle: 'Top regions by volume, revenue, and service SLA',
      child: Column(
        children: [
          SizedBox(
            height: 220,
            child: BarChart(
              BarChartData(
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => const FlLine(color: Color(0xFFE2E8F0)),
                ),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= states.length) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(states[index].state.split(' ').first, style: const TextStyle(fontSize: 11)),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (var i = 0; i < states.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: states[i].revenue,
                          width: 22,
                          borderRadius: BorderRadius.circular(6),
                          color: const Color(0xFF0EA5E9),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...states.take(4).map(
                (state) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(state.state, style: const TextStyle(fontWeight: FontWeight.w700)),
                      ),
                      Text('${state.samples} samples', style: const TextStyle(color: Color(0xFF64748B))),
                      const SizedBox(width: 18),
                      SizedBox(
                        width: 92,
                        child: LinearProgressIndicator(
                          value: state.sla / 100,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(20),
                          backgroundColor: const Color(0xFFE2E8F0),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('${state.sla.toStringAsFixed(1)}%'),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
