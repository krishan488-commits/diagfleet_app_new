import 'package:flutter/material.dart';

import '../../dashboard/screens/dashboard_screen.dart';
import '../../super_admin/screens/approval_management_screen.dart';
import '../../super_admin/screens/finance_dashboard_screen.dart';
import '../../super_admin/screens/reports_analytics_screen.dart';
import '../../super_admin/screens/settings_screen.dart';
import '../../super_admin/screens/territory_management_screen.dart';
import '../../super_admin/screens/user_management_screen.dart';

class PlaceholderPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const PlaceholderPage({
    super.key,
    required this.title,
    this.description = 'This module is wired into the Super Admin workspace and ready for API-backed workflows.',
    this.icon = Icons.dashboard_customize_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF2563EB), size: 34),
          const SizedBox(height: 16),
          Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: const Color(0xFF64748B))),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('Create')),
              OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.download_outlined), label: const Text('Export')),
              OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.history_outlined), label: const Text('Audit trail')),
            ],
          ),
        ],
      ),
    );
  }
}

class DashboardRouter {
  static Widget getPage(String route, String role) {
    switch (route) {
      case '/admin':
        return DashboardScreen(role: role);
      case '/state_head':
        return const PlaceholderPage(title: 'State Head');
      case '/users':
        return const UserManagementScreen();
      case '/create_user':
        return const UserManagementScreen();
      case '/approvals':
        return const ApprovalManagementScreen();
      case '/territories':
        return const TerritoryManagementScreen();
      case '/finance':
      case '/commissions':
      case '/wallet_management':
        return const FinanceDashboardScreen();
      case '/reports':
        return const ReportsAnalyticsScreen();
      case '/settings':
      case '/system_configuration':
        return const SuperAdminSettingsScreen();
      case '/booking':
      case '/booking_list':
        return const PlaceholderPage(title: 'Bookings', icon: Icons.calendar_today_outlined);
      case '/earnings':
      case '/wallet':
      case '/transactions':
      case '/penalties':
        return const FinanceDashboardScreen();
      case '/pricing':
        return const PlaceholderPage(title: 'Pricing & Packages', icon: Icons.inventory_2_outlined);
      case '/permissions':
        return const PlaceholderPage(title: 'Permissions', icon: Icons.admin_panel_settings_outlined);
      case '/suspensions':
        return const PlaceholderPage(title: 'User Suspension', icon: Icons.block_outlined);
      case '/audit_logs':
        return const PlaceholderPage(title: 'Audit Logs', icon: Icons.manage_search_outlined);
      case '/backup':
        return const PlaceholderPage(title: 'Backup & Restore', icon: Icons.backup_outlined);
      case '/notifications':
        return const PlaceholderPage(title: 'Notifications', icon: Icons.notifications_active_outlined);
      case '/vendors':
        return const PlaceholderPage(title: 'Vendors & Partners', icon: Icons.handshake_outlined);
      case '/api_integrations':
        return const PlaceholderPage(title: 'API & Integrations', icon: Icons.api_outlined);
      case '/complaints':
        return const PlaceholderPage(title: 'Complaints & Escalations', icon: Icons.support_agent_outlined);
      case '/district_head':
        return const PlaceholderPage(title: 'District Head');
      case '/bde':
        return const PlaceholderPage(title: 'BDE');
      case '/service_point':
        return const PlaceholderPage(title: 'Service Point');
      case '/phlebo':
        return const PlaceholderPage(title: 'Phlebo');
      case '/runner':
        return const PlaceholderPage(title: 'Runner');
      case '/health_mitra':
        return const PlaceholderPage(title: 'Health Mitra');
      case '/labs':
      case '/lab':
        return const PlaceholderPage(title: 'Labs', icon: Icons.science_outlined);
      case '/tests':
        return const PlaceholderPage(title: 'Tests', icon: Icons.biotech_outlined);
      case '/logistics':
        return const PlaceholderPage(title: 'Logistics', icon: Icons.local_shipping_outlined);
      default:
        return DashboardScreen(role: role);
    }
  }
}
