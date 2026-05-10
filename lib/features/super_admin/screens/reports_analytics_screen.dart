import 'package:flutter/material.dart';

import '../../../services/mock_admin_data_service.dart';
import '../widgets/revenue_analytics_card.dart';
import '../widgets/sample_tracking_card.dart';
import '../widgets/state_performance_card.dart';

class ReportsAnalyticsScreen extends StatelessWidget {
  const ReportsAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const service = MockAdminDataService();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Reports & Analytics', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Executive reporting across revenue, sample lifecycle, state performance, approvals, and complaints.'),
        const SizedBox(height: 18),
        RevenueAnalyticsCard(points: service.revenueTrend()),
        const SizedBox(height: 18),
        LayoutBuilder(builder: (context, constraints) {
          if (constraints.maxWidth < 980) {
            return Column(children: [
              StatePerformanceCard(states: service.statePerformance()),
              const SizedBox(height: 18),
              const SampleTrackingCard(),
            ]);
          }
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: StatePerformanceCard(states: service.statePerformance())),
            const SizedBox(width: 18),
            const Expanded(child: SampleTrackingCard()),
          ]);
        }),
      ],
    );
  }
}
