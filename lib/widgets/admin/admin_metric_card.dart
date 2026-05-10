import 'package:flutter/material.dart';

import '../../models/admin_dashboard_models.dart';

class AdminMetricCard extends StatelessWidget {
  final AdminMetric metric;

  const AdminMetricCard({
    super.key,
    required this.metric,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: metric.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(metric.icon, color: metric.color),
              ),
              const Spacer(),
              Icon(
                metric.positive ? Icons.trending_up : Icons.priority_high,
                size: 18,
                color: metric.positive ? const Color(0xFF059669) : const Color(0xFFB45309),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            metric.value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            metric.label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF475569),
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            metric.change,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: metric.positive ? const Color(0xFF059669) : const Color(0xFFB45309),
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
