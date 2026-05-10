import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import 'package:diagfleet_app/core/config/role_config.dart';
import 'package:diagfleet_app/features/auth/providers/permission_provider.dart';

class Sidebar extends StatefulWidget {
  final String role;
  final String selectedMenu;
  final Function(String) onMenuSelect;

  const Sidebar({
    super.key,
    required this.role,
    required this.selectedMenu,
    required this.onMenuSelect,
  });

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  int hoverIndex = -1;

  bool isCollapsed = false;
  bool isHoverSidebar = false;

  @override
  Widget build(BuildContext context) {

    /// 🔥 FIX 1: SAFE PERMISSION ACCESS
    final permission =
        context.watch<PermissionProvider>().permissions;

    final menu = RoleConfig.getMenuWithPermission(
      widget.role,
      permission,
    );

    /// 🔥 FIX 2: USE selectedMenu (NOT ModalRoute)
    final currentRoute = widget.selectedMenu;

    /// 🔥 FIX 3: WIDTH (double safe)
    final double width = isCollapsed
        ? (isHoverSidebar ? 220.0 : 70.0)
        : 240.0;

    return MouseRegion(
      onEnter: (_) {
        if (isCollapsed) {
          setState(() => isHoverSidebar = true);
        }
      },
      onExit: (_) {
        if (isCollapsed) {
          setState(() => isHoverSidebar = false);
        }
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: width,
        curve: Curves.easeInOut, // 🔥 smoother animation
        color: const Color(0xFF0F172A),

        child: Column(
          children: [

            ////////////////////////////////////////////////////////////
            /// 🔥 HEADER

            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 14),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.white12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  if (!isCollapsed || isHoverSidebar)
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.local_hospital,
                              color: Colors.black, size: 18),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "DiagFleet",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                  IconButton(
                    icon: Icon(
                      isCollapsed
                          ? Icons.menu
                          : Icons.menu_open,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        isCollapsed = !isCollapsed;
                        isHoverSidebar = false; // 🔥 FIX jitter
                      });
                    },
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////////////
            /// 🔥 MENU

            Expanded(
              child: ListView.builder(
                itemCount: menu.length,
                itemBuilder: (context, index) {
                  final item = menu[index];

                  /// SECTION
                  if (item.isSection) {
                    return (isCollapsed && !isHoverSidebar)
                        ? const SizedBox()
                        : Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            child: Text(
                              item.title,
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                  }

                  final isSelected =
                      item.route == currentRoute;

                  final isHover = hoverIndex == index;

                  return MouseRegion(
                    onEnter: (_) => setState(() => hoverIndex = index),
                    onExit: (_) => setState(() => hoverIndex = -1),

                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),

                      onTap: () async {

                        /// 🔥 LOGOUT
                        if (item.title == "Logout") {
                          await FirebaseAuth.instance.signOut();
                          if (context.mounted) {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              "/login",
                              (route) => false,
                            );
                          }
                          return;
                        }

                        /// 🔥 ROUTE SWITCH
                        if (item.route != null) {
                          widget.onMenuSelect(item.route!);
                        }
                      },

                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 8),

                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF2563EB)
                              : isHover
                                  ? Colors.white10
                                  : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Row(
                          children: [

                            /// ACTIVE BAR
                            if (isSelected)
                              Container(
                                width: 4,
                                height: 26,
                                margin: const EdgeInsets.only(right: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              )
                            else
                              const SizedBox(width: 10),

                            /// ICON
                            Icon(item.icon, color: Colors.white),

                            const SizedBox(width: 12),

                            /// TEXT
                            if (!isCollapsed || isHoverSidebar)
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}