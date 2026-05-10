import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

////////////////////////////////////////////////////////////
/// CONTROLLER

import '../controller/dashboard_controller.dart';

////////////////////////////////////////////////////////////
/// DASHBOARD VIEWS

import '../../super_admin/screens/super_admin_dashboard_screen.dart';

////////////////////////////////////////////////////////////
/// PLACEHOLDER SCREEN

class RolePlaceholder extends StatelessWidget {

  final String title;

  const RolePlaceholder({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(14),
              ),

              child: Center(
                child: Text(
                  "$title Dashboard",

                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// DASHBOARD SCREEN

class DashboardScreen extends StatelessWidget {

  final String role;

  const DashboardScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(

      ////////////////////////////////////////////////////////
      /// SINGLE CONTROLLER

      create: (_) {

        final ctrl =
            DashboardController();

        //////////////////////////////////////////////////////
        /// LIVE ROLE

        ctrl.role = role;

        //////////////////////////////////////////////////////
        /// LOAD DATA

        ctrl.loadDashboard();

        return ctrl;
      },

      child: Consumer<DashboardController>(

        builder: (context, ctrl, _) {

          ////////////////////////////////////////////////////
          /// ROLE BASED VIEW

          switch (role) {

            ////////////////////////////////////////////////
            /// ADMIN

            case "ADM":

              return const SuperAdminDashboardScreen();

            ////////////////////////////////////////////////
            /// STATE HEAD

            case "SH":

              return const RolePlaceholder(
                title: "State Head",
              );

            ////////////////////////////////////////////////
            /// DISTRICT HEAD

            case "DH":

              return const RolePlaceholder(
                title: "District Head",
              );

            ////////////////////////////////////////////////
            /// BDE

            case "BDE":

              return const RolePlaceholder(
                title: "BDE",
              );

            ////////////////////////////////////////////////
            /// PHLEBO

            case "PHL":

              return const RolePlaceholder(
                title: "Phlebo",
              );

            ////////////////////////////////////////////////
            /// RUNNER

            case "RUN":

              return const RolePlaceholder(
                title: "Runner",
              );

            ////////////////////////////////////////////////
            /// SERVICE POINT

            case "SP":

              return const RolePlaceholder(
                title: "Service Point",
              );

            ////////////////////////////////////////////////
            /// HEALTH MITRA

            case "HM":

              return const RolePlaceholder(
                title: "Health Mitra",
              );

            ////////////////////////////////////////////////
            /// FINANCE

            case "FIN":

              return const RolePlaceholder(
                title: "Finance",
              );

            ////////////////////////////////////////////////
            /// DEFAULT

            default:

              return const Center(
                child: Text("No Access"),
              );
          }
        },
      ),
    );
  }
}
