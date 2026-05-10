import 'package:flutter/material.dart';

class QuickActionsFab extends StatefulWidget {
  const QuickActionsFab({super.key});

  @override
  State<QuickActionsFab> createState() => _QuickActionsFabState();
}

class _QuickActionsFabState extends State<QuickActionsFab> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _open = false;

  static const _actions = [
    _QuickAction('Add User', Icons.person_add_alt_outlined),
    _QuickAction('Add Franchise', Icons.storefront_outlined),
    _QuickAction('Add Lab', Icons.science_outlined),
    _QuickAction('Add Health Mitra', Icons.health_and_safety_outlined),
    _QuickAction('Create Announcement', Icons.campaign_outlined),
    _QuickAction('Add Package/Test', Icons.inventory_2_outlined),
    _QuickAction('Assign Territory', Icons.add_location_alt_outlined),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 220));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    _open ? _controller.forward() : _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizeTransition(
          sizeFactor: CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
          axisAlignment: -1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final action in _actions)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FloatingActionButton.extended(
                    heroTag: action.label,
                    onPressed: () {
                      _toggle();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${action.label} workflow opened'), behavior: SnackBarBehavior.floating),
                      );
                    },
                    icon: Icon(action.icon),
                    label: Text(action.label),
                  ),
                ),
            ],
          ),
        ),
        FloatingActionButton(
          heroTag: 'quick-actions-main',
          onPressed: _toggle,
          tooltip: 'Quick actions',
          child: AnimatedRotation(
            turns: _open ? 0.125 : 0,
            duration: const Duration(milliseconds: 180),
            child: Icon(_open ? Icons.close : Icons.add),
          ),
        ),
      ],
    );
  }
}

class _QuickAction {
  final String label;
  final IconData icon;

  const _QuickAction(this.label, this.icon);
}
