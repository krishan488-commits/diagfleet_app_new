import 'package:flutter/material.dart';

import '../../../services/mock_admin_data_service.dart';
import '../../../widgets/admin/admin_section_card.dart';

class FinanceDashboardScreen extends StatelessWidget {
  const FinanceDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const service = MockAdminDataService();
    final summaries = service.finance();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Finance Dashboard', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Revenue control, commission management, wallets, settlement cycles, refunds, and accounting exports.'),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: summaries.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 1100 ? 4 : MediaQuery.of(context).size.width > 680 ? 2 : 1,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 2.0,
          ),
          itemBuilder: (context, index) {
            final item = summaries[index];
            return Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.account_balance_outlined, color: item.color),
                const Spacer(),
                Text(item.amount, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(item.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                Text(item.note, style: const TextStyle(color: Color(0xFF64748B))),
              ]),
            );
          },
        ),
        const SizedBox(height: 18),
        AdminSectionCard(
          title: 'Payout control queue',
          subtitle: 'Approve, hold, reconcile, and export partner payouts',
          child: Column(
            children: [
              for (final row in const [
                ['Franchise commission batch', 'Rs 18.2 L', 'Ready for approval'],
                ['Phlebo incentives', 'Rs 6.8 L', 'Bank validation pending'],
                ['Lab partner settlement', 'Rs 42.5 L', 'GST reconciliation'],
              ])
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(child: Icon(Icons.payments_outlined)),
                  title: Text(row[0], style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(row[2]),
                  trailing: Text(row[1], style: const TextStyle(fontWeight: FontWeight.w900)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
