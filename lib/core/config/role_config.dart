import 'package:flutter/material.dart';

import '../../features/auth/models/permission_model.dart';
import 'permission_config.dart';

class MenuItemModel {
  final String title;
  final IconData? icon;
  final String? route;
  final bool isSection;
  final bool isChild;
  final String? permissionKey;

  const MenuItemModel({
    required this.title,
    this.icon,
    this.route,
    this.isSection = false,
    this.isChild = false,
    this.permissionKey,
  });

  factory MenuItemModel.item(
    String title,
    IconData icon,
    String route, {
    String? permissionKey,
  }) {
    return MenuItemModel(
      title: title,
      icon: icon,
      route: route,
      permissionKey: permissionKey,
    );
  }

  factory MenuItemModel.child(
    String title,
    IconData icon,
    String route, {
    String? permissionKey,
  }) {
    return MenuItemModel(
      title: title,
      icon: icon,
      route: route,
      isChild: true,
      permissionKey: permissionKey,
    );
  }

  factory MenuItemModel.section(String title) {
    return MenuItemModel(title: title, isSection: true);
  }
}

class RoleConfig {
  static List<MenuItemModel> getMenu(String role) {
    switch (role) {
      case 'ADM':
        return [
          MenuItemModel.item('Dashboard', Icons.dashboard_outlined, '/admin'),
          MenuItemModel.section('Command'),
          MenuItemModel.item('User Management', Icons.people_alt_outlined, '/users'),
          MenuItemModel.item('Approvals', Icons.fact_check_outlined, '/approvals'),
          MenuItemModel.item('Territory Management', Icons.public_outlined, '/territories'),
          MenuItemModel.item('Pricing & Packages', Icons.inventory_2_outlined, '/pricing'),
          MenuItemModel.item('Commission & Payouts', Icons.payments_outlined, '/commissions'),
          MenuItemModel.item('Wallet Management', Icons.account_balance_wallet_outlined, '/wallet_management'),
          MenuItemModel.item('Finance & Accounting', Icons.account_balance_outlined, '/finance'),
          MenuItemModel.section('Governance'),
          MenuItemModel.item('System Configuration', Icons.tune_outlined, '/system_configuration'),
          MenuItemModel.item('Permissions', Icons.admin_panel_settings_outlined, '/permissions'),
          MenuItemModel.item('User Suspension', Icons.block_outlined, '/suspensions'),
          MenuItemModel.item('Audit Logs', Icons.manage_search_outlined, '/audit_logs'),
          MenuItemModel.item('Backup & Restore', Icons.backup_outlined, '/backup'),
          MenuItemModel.item('Notifications', Icons.notifications_active_outlined, '/notifications'),
          MenuItemModel.section('Ecosystem'),
          MenuItemModel.item('Vendors & Partners', Icons.handshake_outlined, '/vendors'),
          MenuItemModel.item('API & Integrations', Icons.api_outlined, '/api_integrations'),
          MenuItemModel.item('Reports & Analytics', Icons.bar_chart_outlined, '/reports'),
          MenuItemModel.item('Complaints & Escalations', Icons.support_agent_outlined, '/complaints'),
          MenuItemModel.item('Settings', Icons.settings_outlined, '/settings'),
        ];

      case 'BDE':
        return [
          MenuItemModel.item('Dashboard', Icons.dashboard_outlined, '/bde'),
          MenuItemModel.item('Leads', Icons.person_add_alt_outlined, '/leads'),
          MenuItemModel.item('Bookings', Icons.calendar_today_outlined, '/booking'),
          MenuItemModel.item('Earnings', Icons.currency_rupee, '/earnings'),
        ];

      default:
        return [
          MenuItemModel.item('Dashboard', Icons.dashboard_outlined, '/admin'),
        ];
    }
  }

  static List<MenuItemModel> getMenuWithPermission(String role, PermissionModel? p) {
    final menu = getMenu(role);

    if (p == null || role == 'ADM') return menu;

    return menu.where((item) {
      if (item.isSection) return true;
      if (item.permissionKey == null) return true;
      return PermissionConfig.check(item.permissionKey!, p);
    }).toList();
  }
}
