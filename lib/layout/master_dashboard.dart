import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// 🔥 ROLE PROVIDER
import 'package:diagfleet_app/features/auth/providers/role_provider.dart';

/// 🔥 APP SCAFFOLD
import 'package:diagfleet_app/shared/widgets/layout/app_scaffold.dart';

/// 🔥 ROUTER
import 'package:diagfleet_app/features/dashboard/router/dashboard_router.dart';

class MasterDashboard extends StatefulWidget {
  final String role;

  const MasterDashboard({
    super.key,
    required this.role,
  });

  @override
  State<MasterDashboard> createState() =>
      _MasterDashboardState();
}

class _MasterDashboardState
    extends State<MasterDashboard> {

  ////////////////////////////////////////////////////////////
  /// 🔥 CURRENT ROUTE

  String currentRoute = "/admin";

  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    final role =
        context.watch<RoleProvider>().role ?? widget.role;

    return AppScaffold(

      //////////////////////////////////////////////////////////
      /// 🔥 USER ROLE

      role: role,

      //////////////////////////////////////////////////////////
      /// 🔥 CURRENT ROUTE

      currentRoute: currentRoute,

      //////////////////////////////////////////////////////////
      /// 🔥 PAGE CONTENT

      child: DashboardRouter.getPage(
        currentRoute,
        role,
      ),

      //////////////////////////////////////////////////////////
      /// 🔥 ROUTE CHANGE

      onRouteChanged: (route) {
        setState(() {
          currentRoute = route;
        });
      },
    );
  }
}