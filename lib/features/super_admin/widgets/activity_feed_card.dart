import 'package:flutter/material.dart';

import '../../../models/admin_dashboard_models.dart';
import '../../../widgets/admin/admin_section_card.dart';

class ActivityFeedCard extends StatelessWidget {
  final List<ActivityEvent> events;

  const ActivityFeedCard({
    super.key,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    return AdminSectionCard(
      title: 'Live activity feed',
      subtitle: 'Audit-ready operational activity across the platform',
      child: Column(
        children: [
          for (final event in events)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 38,
                    width: 38,
                    decoration: BoxDecoration(
                      color: event.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(event.icon, color: event.color, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text('${event.actor} • ${event.time}', style: const TextStyle(color: Color(0xFF64748B))),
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
