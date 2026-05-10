import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:diagfleet_app/features/dashboard/controller/dashboard_controller.dart';
import 'package:diagfleet_app/features/alerts/widgets/notification_center.dart';

class AppTopbar extends StatelessWidget {

  final String currentRoute;

  const AppTopbar({
    super.key,
    required this.currentRoute,
  });

  ////////////////////////////////////////////////////////////
  /// PAGE TITLE

  String getTitle() {

    switch (currentRoute) {

      case "/admin":
        return "Dashboard";

      case "/users":
        return "User Management";

      case "/approvals":
        return "Approvals";

      case "/territories":
        return "Territory Management";

      case "/finance":
        return "Finance & Accounting";

      case "/commissions":
        return "Commission & Payouts";

      case "/wallet_management":
        return "Wallet Management";

      case "/pricing":
        return "Pricing & Packages";

      case "/create_user":
        return "Create User";

      case "/booking":
        return "Bookings";

      case "/earnings":
        return "Earnings";

      case "/wallet":
        return "Wallet";

      case "/transactions":
        return "Ledger";

      case "/penalties":
        return "Penalties";

      case "/reports":
        return "Reports & Analytics";

      case "/system_configuration":
        return "System Configuration";

      case "/permissions":
        return "Permissions";

      case "/suspensions":
        return "User Suspension";

      case "/audit_logs":
        return "Audit Logs";

      case "/backup":
        return "Backup & Restore";

      case "/notifications":
        return "Notifications";

      case "/vendors":
        return "Vendors & Partners";

      case "/api_integrations":
        return "API & Integrations";

      case "/complaints":
        return "Complaints & Escalations";

      case "/settings":
        return "Settings";

      case "/district_head":
        return "District Head";

      case "/state_head":
        return "State Head";

      case "/service_point":
        return "Service Point";

      case "/phlebo":
        return "Phlebo";

      case "/runner":
        return "Runner";

      case "/health_mitra":
        return "Health Mitra";

      default:
        return "Dashboard";
    }
  }

  ////////////////////////////////////////////////////////////
  /// BREADCRUMB

  String getBreadcrumb() {

    switch (currentRoute) {

      case "/wallet":
        return "Finance / Wallet";

      case "/transactions":
        return "Finance / Ledger";

      case "/penalties":
        return "Finance / Penalties";

      case "/earnings":
        return "Finance / Earnings";

      case "/booking":
        return "Operations / Bookings";

      case "/users":
        return "Command / User Management";

      case "/approvals":
        return "Command / Approvals";

      case "/territories":
        return "Command / Territories";

      case "/finance":
        return "Finance / Accounting";

      case "/commissions":
        return "Finance / Commission";

      case "/wallet_management":
        return "Finance / Wallets";

      case "/create_user":
        return "Users / Create User";

      case "/reports":
        return "Analytics / Reports";

      case "/settings":
      case "/system_configuration":
        return "System / Configuration";

      default:
        return "Dashboard";
    }
  }

  ////////////////////////////////////////////////////////////
  /// MOBILE CHECK

  bool isMobile(BuildContext context) {
    return MediaQuery.of(context)
            .size
            .width <
        900;
  }

  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    final controller =
        context.watch<DashboardController>();

    final mobile =
        isMobile(context);

    return Container(

      height: 72,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        border: Border(
          bottom: BorderSide(
            color:
                Colors.grey.shade200,
          ),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.03,
            ),

            blurRadius: 8,

            offset:
                const Offset(0, 2),
          ),
        ],
      ),

      child: Row(
        children: [

          //////////////////////////////////////////////////////
          /// MOBILE MENU

          if (mobile)

            Builder(
              builder: (context) {

                return IconButton(

                  icon:
                      const Icon(Icons.menu),

                  onPressed: () {

                    Scaffold.of(context)
                        .openDrawer();
                  },
                );
              },
            ),

          //////////////////////////////////////////////////////
          /// TITLE + BREADCRUMB

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: [

                Text(
                  getBreadcrumb(),

                  style: TextStyle(
                    fontSize: 12,
                    color:
                        Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  getTitle(),

                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          //////////////////////////////////////////////////////
          /// SEARCH

          if (!mobile)

            SizedBox(

              width: 300,

              child: TextField(

                onChanged:
                    controller.setSearch,

                decoration:
                    InputDecoration(

                  hintText:
                      "Search bookings, users...",

                  prefixIcon:
                      const Icon(Icons.search),

                  filled: true,

                  fillColor:
                      Colors.grey.shade100,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                      12,
                    ),

                    borderSide:
                        BorderSide.none,
                  ),

                  contentPadding:
                      const EdgeInsets.symmetric(
                    vertical: 0,
                  ),
                ),
              ),
            ),

          const SizedBox(width: 14),

          IconButton(
            tooltip: "Quick search Ctrl+K",
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Quick search ready"),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.keyboard_command_key_outlined),
          ),

          IconButton(
            tooltip: "Announcements",
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Announcement center opened"),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.campaign_outlined),
          ),

          //////////////////////////////////////////////////////
          /// LIVE NOTIFICATIONS

          StreamBuilder<QuerySnapshot>(

            stream:
                FirebaseFirestore.instance
                    .collection('alerts')
                    .snapshots(),

            builder: (context, snap) {

              final count =
                  snap.data?.docs.length ??
                      0;

              return Stack(
                children: [

                  //////////////////////////////////////////////////
                  /// BUTTON

                  IconButton(

                    tooltip:
                        "Notifications",

                    icon: const Icon(
                      Icons.notifications_none,
                      size: 28,
                    ),

                    onPressed: () {

                      showGeneralDialog(

                        context: context,

                        barrierDismissible:
                            true,

                        barrierLabel:
                            "Notifications",

                        transitionDuration:
                            const Duration(
                          milliseconds: 250,
                        ),

                        pageBuilder:
                            (_, __, ___) {

                          return const Align(

                            alignment:
                                Alignment
                                    .centerRight,

                            child:
                                NotificationCenter(),
                          );
                        },
                      );
                    },
                  ),

                  //////////////////////////////////////////////////
                  /// BADGE

                  if (count > 0)

                    Positioned(
                      right: 4,
                      top: 4,

                      child: Container(

                        padding:
                            const EdgeInsets.all(
                          5,
                        ),

                        decoration:
                            const BoxDecoration(
                          color: Colors.red,
                          shape:
                              BoxShape.circle,
                        ),

                        child: Text(

                          count > 99
                              ? "99+"
                              : "$count",

                          style:
                              const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),

          const SizedBox(width: 12),

          IconButton(
            tooltip: "Toggle dark mode",
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Theme preference saved for this session"),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.dark_mode_outlined),
          ),

          const SizedBox(width: 8),

          //////////////////////////////////////////////////////
          /// PROFILE

          PopupMenuButton<String>(

            tooltip: "Account",

            offset:
                const Offset(0, 45),

            shape:
                RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(
                12,
              ),
            ),

            child: Row(
              children: [

                //////////////////////////////////////////////////
                /// AVATAR

                Container(

                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.blue,
                      width: 2,
                    ),
                    shape: BoxShape.circle,
                  ),

                  child: const CircleAvatar(
                    radius: 18,
                    backgroundColor:
                        Colors.blue,
                    child: Text(
                      "A",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                //////////////////////////////////////////////////
                /// NAME

                if (!mobile)
                  const SizedBox(width: 10),

                if (!mobile)

                  Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: const [

                      Text(
                        "Admin",
                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),

                      Text(
                        "Administrator",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
              ],
            ),

            //////////////////////////////////////////////////////
            /// MENU

            itemBuilder: (context) => const [

              PopupMenuItem(
                value: "profile",
                child: Text("Profile"),
              ),

              PopupMenuItem(
                value: "settings",
                child: Text("Settings"),
              ),

              PopupMenuItem(
                value: "logout",
                child: Text("Logout"),
              ),
            ],

            //////////////////////////////////////////////////////
            /// ACTIONS

            onSelected: (value) {

              if (value == "settings") {

                Navigator.pushNamed(
                  context,
                  "/settings",
                );
              }

              if (value == "logout") {

                Navigator.pushNamedAndRemoveUntil(

                  context,

                  "/login",

                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
