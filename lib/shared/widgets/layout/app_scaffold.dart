import 'package:flutter/material.dart';

import 'app_sidebar.dart';
import 'app_topbar.dart';
import 'quick_actions_fab.dart';

class AppScaffold extends StatefulWidget {

  final String role;
  final Widget child;

  /// 🔥 CURRENT ROUTE
  final String currentRoute;

  /// 🔥 ROUTE CHANGE CALLBACK
  final Function(String route) onRouteChanged;

  const AppScaffold({
    super.key,
    required this.role,
    required this.child,
    required this.currentRoute,
    required this.onRouteChanged,
  });

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {

  ////////////////////////////////////////////////////////////

  bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 900;
  }

  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    final mobile = isMobile(context);

    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),
      floatingActionButton: const QuickActionsFab(),

      //////////////////////////////////////////////////////////
      /// 🔥 MOBILE DRAWER

      drawer: mobile
          ? Drawer(
              child: Sidebar(
                role: widget.role,
                selectedMenu: widget.currentRoute,

                /// 🔥 ROUTE SWITCH
                onMenuSelect: (route) {
                  Navigator.pop(context);

                  widget.onRouteChanged(route);
                },
              ),
            )
          : null,

      //////////////////////////////////////////////////////////
      /// 🔥 BODY

      body: Row(
        children: [

          //////////////////////////////////////////////////////
          /// 🔥 DESKTOP SIDEBAR

          if (!mobile)
            Sidebar(
              role: widget.role,
              selectedMenu: widget.currentRoute,

              /// 🔥 ROUTE SWITCH
              onMenuSelect: widget.onRouteChanged,
            ),

          //////////////////////////////////////////////////////
          /// 🔥 MAIN AREA

          Expanded(
            child: Column(
              children: [

                //////////////////////////////////////////////////
                /// 🔥 TOPBAR

                AppTopbar(
                  currentRoute: widget.currentRoute,
                ),

                //////////////////////////////////////////////////
                /// 🔥 PAGE CONTENT

                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    color: const Color(0xFFF5F7FB),

                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: SingleChildScrollView(
                        key: ValueKey(widget.currentRoute),
                      child: widget.child,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
