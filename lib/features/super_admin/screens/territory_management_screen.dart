import 'package:flutter/material.dart';

import '../../../services/mock_admin_data_service.dart';
import '../../../widgets/admin/admin_section_card.dart';

class TerritoryManagementScreen extends StatelessWidget {
  const TerritoryManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const service = MockAdminDataService();
    final territories = service.territories();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Territory Management', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Assign zones, states, districts, service points, franchise ownership, and field-force coverage.'),
        const SizedBox(height: 18),
        AdminSectionCard(
          title: 'National territory map',
          subtitle: 'Coverage health by operating zone',
          trailing: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.add_location_alt_outlined), label: const Text('Assign territory')),
          child: Column(
            children: [
              for (final territory in territories)
                Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
                  child: Row(
                    children: [
                      const Icon(Icons.public, color: Color(0xFF2563EB)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(territory.name, style: const TextStyle(fontWeight: FontWeight.w900)),
                          Text('${territory.owner} • ${territory.districts} districts • ${territory.servicePoints} service points', style: const TextStyle(color: Color(0xFF64748B))),
                        ]),
                      ),
                      SizedBox(
                        width: 180,
                        child: LinearProgressIndicator(value: territory.coverage / 100, minHeight: 8, borderRadius: BorderRadius.circular(20)),
                      ),
                      const SizedBox(width: 12),
                      Text('${territory.coverage.toStringAsFixed(0)}%', style: const TextStyle(fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
