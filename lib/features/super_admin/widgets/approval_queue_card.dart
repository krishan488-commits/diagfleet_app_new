import 'package:flutter/material.dart';

import '../../../models/admin_dashboard_models.dart';
import '../../../widgets/admin/admin_section_card.dart';
import '../../../widgets/admin/empty_state.dart';

class ApprovalQueueCard extends StatelessWidget {
  final List<ApprovalQueueItem> approvals;
  final void Function(String message)? onAction;

  const ApprovalQueueCard({
    super.key,
    required this.approvals,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return AdminSectionCard(
      title: 'Pending approvals',
      subtitle: 'Franchise, lab, Health Mitra, CHW, phlebo, and runner onboarding',
      trailing: TextButton.icon(
        onPressed: () => onAction?.call('Approval queue refreshed'),
        icon: const Icon(Icons.refresh),
        label: const Text('Refresh'),
      ),
      child: approvals.isEmpty
          ? const AdminEmptyState(
              icon: Icons.fact_check_outlined,
              title: 'No approvals waiting',
              message: 'New onboarding requests will appear here after KYC submission.',
            )
          : Column(
              children: [
                for (final approval in approvals)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2563EB).withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.domain_verification_outlined, color: Color(0xFF2563EB)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(approval.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                              const SizedBox(height: 4),
                              Text('${approval.type} • ${approval.location} • ${approval.submittedAt}', style: const TextStyle(color: Color(0xFF64748B))),
                            ],
                          ),
                        ),
                        _RiskChip(risk: approval.risk),
                        const SizedBox(width: 8),
                        FilledButton.tonal(
                          onPressed: () => onAction?.call('${approval.name} opened for review'),
                          child: const Text('Review'),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}

class _RiskChip extends StatelessWidget {
  final String risk;

  const _RiskChip({required this.risk});

  @override
  Widget build(BuildContext context) {
    final color = switch (risk) {
      'High' => const Color(0xFFEF4444),
      'Medium' => const Color(0xFFF59E0B),
      _ => const Color(0xFF10B981),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(risk, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 12)),
    );
  }
}
