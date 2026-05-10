import 'package:flutter/material.dart';

import '../../../services/mock_admin_data_service.dart';
import '../../../widgets/admin/admin_section_card.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  final MockAdminDataService _service = const MockAdminDataService();
  String _query = '';
  String _role = 'All roles';

  @override
  Widget build(BuildContext context) {
    final users = _service.users().where((user) {
      final matchesQuery = '${user.name} ${user.role} ${user.territory}'.toLowerCase().contains(_query.toLowerCase());
      final matchesRole = _role == 'All roles' || user.role == _role;
      return matchesQuery && matchesRole;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Header(onCreate: () => _snack('Create user workflow opened')),
        const SizedBox(height: 18),
        AdminSectionCard(
          title: 'Users and access control',
          subtitle: 'Create, edit, suspend, and audit users across operational roles',
          child: Column(
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: 360,
                    child: TextField(
                      onChanged: (value) => setState(() => _query = value),
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Search users, territories, roles',
                      ),
                    ),
                  ),
                  DropdownMenu<String>(
                    initialSelection: _role,
                    onSelected: (value) => setState(() => _role = value ?? 'All roles'),
                    dropdownMenuEntries: const [
                      DropdownMenuEntry(value: 'All roles', label: 'All roles'),
                      DropdownMenuEntry(value: 'Lab Admin', label: 'Lab Admin'),
                      DropdownMenuEntry(value: 'Franchise Owner', label: 'Franchise Owner'),
                      DropdownMenuEntry(value: 'Health Mitra', label: 'Health Mitra'),
                      DropdownMenuEntry(value: 'Phlebo', label: 'Phlebo'),
                      DropdownMenuEntry(value: 'Runner', label: 'Runner'),
                    ],
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => _snack('Bulk permission audit queued'),
                    icon: const Icon(Icons.security_outlined),
                    label: const Text('Audit permissions'),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
                  columns: const [
                    DataColumn(label: Text('User')),
                    DataColumn(label: Text('Role')),
                    DataColumn(label: Text('Territory')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('Last seen')),
                    DataColumn(label: Text('Rating')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rows: [
                    for (final user in users)
                      DataRow(
                        cells: [
                          DataCell(Text(user.name, style: const TextStyle(fontWeight: FontWeight.w800))),
                          DataCell(Text(user.role)),
                          DataCell(Text(user.territory)),
                          DataCell(_StatusPill(status: user.status)),
                          DataCell(Text(user.lastSeen)),
                          DataCell(Text(user.rating.toStringAsFixed(1))),
                          DataCell(
                            Wrap(
                              spacing: 4,
                              children: [
                                IconButton(
                                  tooltip: 'Edit',
                                  onPressed: () => _snack('${user.name} opened for editing'),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                                IconButton(
                                  tooltip: 'Suspend',
                                  onPressed: () => _snack('Suspension review opened for ${user.name}'),
                                  icon: const Icon(Icons.block_outlined),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onCreate;

  const _Header({required this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 520,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('User Management', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 6),
              const Text('Manage Super Admin controlled users, roles, permissions, and suspension workflows.'),
            ],
          ),
        ),
        FilledButton.icon(onPressed: onCreate, icon: const Icon(Icons.person_add_alt), label: const Text('Add user')),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String status;

  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Active' => const Color(0xFF059669),
      'Training' => const Color(0xFF2563EB),
      'Suspended' => const Color(0xFFDC2626),
      _ => const Color(0xFF64748B),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.w800)),
    );
  }
}
