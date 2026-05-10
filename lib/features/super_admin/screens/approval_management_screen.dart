import 'package:flutter/material.dart';

import '../../../services/mock_admin_data_service.dart';
import '../../../widgets/admin/admin_section_card.dart';
import '../widgets/approval_queue_card.dart';

class ApprovalManagementScreen extends StatelessWidget {
  const ApprovalManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const service = MockAdminDataService();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Approval Management', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Govern onboarding, KYC, compliance checks, lab credentials, franchise documents, and field force activation.'),
        const SizedBox(height: 18),
        ApprovalQueueCard(
          approvals: service.approvals(),
          onAction: (message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating)),
        ),
        const SizedBox(height: 18),
        AdminSectionCard(
          title: 'Approval SLA board',
          subtitle: 'Operational queue pressure by entity type',
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: const [
              _SlaTile(label: 'Franchise', value: '38', sla: '91%', icon: Icons.storefront_outlined),
              _SlaTile(label: 'Labs', value: '24', sla: '88%', icon: Icons.science_outlined),
              _SlaTile(label: 'Health Mitra', value: '46', sla: '95%', icon: Icons.health_and_safety_outlined),
              _SlaTile(label: 'Phlebo/Runner', value: '38', sla: '93%', icon: Icons.badge_outlined),
            ],
          ),
        ),
      ],
    );
  }
}

class _SlaTile extends StatelessWidget {
  final String label;
  final String value;
  final String sla;
  final IconData icon;

  const _SlaTile({required this.label, required this.value, required this.sla, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF2563EB)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                Text('$label • SLA $sla', style: const TextStyle(color: Color(0xFF64748B))),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
