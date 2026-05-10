import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../widgets/admin/admin_section_card.dart';

class SampleTrackingCard extends StatelessWidget {
  const SampleTrackingCard({super.key});

  @override
  Widget build(BuildContext context) {
    const segments = [
      _SampleSegment('Collected', 46, Color(0xFF10B981)),
      _SampleSegment('In transit', 28, Color(0xFF2563EB)),
      _SampleSegment('At lab', 18, Color(0xFFF59E0B)),
      _SampleSegment('Delayed', 8, Color(0xFFEF4444)),
    ];

    return AdminSectionCard(
      title: 'Live sample tracking',
      subtitle: 'Current sample movement and SLA posture',
      child: Row(
        children: [
          SizedBox(
            height: 172,
            width: 172,
            child: PieChart(
              PieChartData(
                centerSpaceRadius: 46,
                sectionsSpace: 3,
                sections: [
                  for (final segment in segments)
                    PieChartSectionData(
                      value: segment.value.toDouble(),
                      color: segment.color,
                      radius: 28,
                      title: '',
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              children: [
                for (final segment in segments)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(color: segment.color, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(segment.label, style: const TextStyle(fontWeight: FontWeight.w700))),
                        Text('${segment.value}%'),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SampleSegment {
  final String label;
  final int value;
  final Color color;

  const _SampleSegment(this.label, this.value, this.color);
}
