import 'package:flutter/material.dart';

import '../../../models/admin_dashboard_models.dart';
import '../../../services/mock_admin_data_service.dart';
import '../../../widgets/admin/admin_metric_card.dart';
import '../../../widgets/admin/loading_panel.dart';
import '../widgets/activity_feed_card.dart';
import '../widgets/approval_queue_card.dart';
import '../widgets/revenue_analytics_card.dart';
import '../widgets/sample_tracking_card.dart';
import '../widgets/state_performance_card.dart';

class SuperAdminDashboardScreen extends StatefulWidget {
  const SuperAdminDashboardScreen({super.key});

  @override
  State<SuperAdminDashboardScreen> createState() => _SuperAdminDashboardScreenState();
}

class _SuperAdminDashboardScreenState extends State<SuperAdminDashboardScreen> {
  final MockAdminDataService _service = const MockAdminDataService();
  late Future<List<AdminMetric>> _metricsFuture;

  @override
  void initState() {
    super.initState();
    _metricsFuture = _service.metrics();
  }

  void _notify(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final metricsColumns = width > 1280 ? 4 : width > 760 ? 2 : 1;
    final revenue = _service.revenueTrend();
    final states = _service.statePerformance();
    final approvals = _service.approvals();
    final events = _service.activityFeed();

    return FutureBuilder<List<AdminMetric>>(
      future: _metricsFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const AdminLoadingPanel(label: 'Loading national command center');
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DashboardHeader(onAction: _notify),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: snapshot.data!.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: metricsColumns,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: width < 520 ? 1.55 : 1.8,
              ),
              itemBuilder: (context, index) => AdminMetricCard(metric: snapshot.data![index]),
            ),
            const SizedBox(height: 18),
            LayoutBuilder(
              builder: (context, constraints) {
                final twoColumn = constraints.maxWidth >= 1100;
                if (!twoColumn) {
                  return Column(
                    children: [
                      RevenueAnalyticsCard(points: revenue),
                      const SizedBox(height: 18),
                      StatePerformanceCard(states: states),
                      const SizedBox(height: 18),
                      const SampleTrackingCard(),
                      const SizedBox(height: 18),
                      ApprovalQueueCard(approvals: approvals, onAction: _notify),
                      const SizedBox(height: 18),
                      ActivityFeedCard(events: events),
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 7,
                      child: Column(
                        children: [
                          RevenueAnalyticsCard(points: revenue),
                          const SizedBox(height: 18),
                          ApprovalQueueCard(approvals: approvals, onAction: _notify),
                        ],
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          StatePerformanceCard(states: states),
                          const SizedBox(height: 18),
                          const SampleTrackingCard(),
                          const SizedBox(height: 18),
                          ActivityFeedCard(events: events),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  final void Function(String message) onAction;

  const _DashboardHeader({required this.onAction});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 14,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 560,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Super Admin Command Center',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                'National overview for users, approvals, territories, revenue, sample movement, and escalations.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: const Color(0xFF64748B)),
              ),
            ],
          ),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            OutlinedButton.icon(
              onPressed: () => onAction('National report export queued'),
              icon: const Icon(Icons.download_outlined),
              label: const Text('Export'),
            ),
            FilledButton.icon(
              onPressed: () => onAction('Announcement composer opened'),
              icon: const Icon(Icons.campaign_outlined),
              label: const Text('Announcement'),
            ),
          ],
        ),
      ],
    );
  }
}
