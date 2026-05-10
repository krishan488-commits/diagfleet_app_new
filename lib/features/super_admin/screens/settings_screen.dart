import 'package:flutter/material.dart';

import '../../../widgets/admin/admin_section_card.dart';

class SuperAdminSettingsScreen extends StatelessWidget {
  const SuperAdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('System Settings', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Configure platform rules, permissions, integrations, notifications, backup, and audit policies.'),
        const SizedBox(height: 18),
        AdminSectionCard(
          title: 'Configuration controls',
          subtitle: 'Firebase/Supabase, REST API, permissions, notifications, and backup readiness',
          child: Column(
            children: const [
              _SettingSwitch(title: 'Require two-factor approval for finance payouts', value: true),
              _SettingSwitch(title: 'Enable REST partner API key rotation alerts', value: true),
              _SettingSwitch(title: 'Auto-suspend users after repeated SLA breach review', value: false),
              _SettingSwitch(title: 'Nightly encrypted backup and restore verification', value: true),
            ],
          ),
        ),
        const SizedBox(height: 18),
        AdminSectionCard(
          title: 'Integration readiness',
          subtitle: 'Production structure is ready for Firebase, Supabase, and REST services',
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              Chip(label: Text('Firebase Auth')),
              Chip(label: Text('Cloud Firestore')),
              Chip(label: Text('Supabase adapter-ready')),
              Chip(label: Text('REST repositories')),
              Chip(label: Text('Audit logging')),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingSwitch extends StatelessWidget {
  final String title;
  final bool value;

  const _SettingSwitch({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      value: value,
      onChanged: (_) {},
    );
  }
}
