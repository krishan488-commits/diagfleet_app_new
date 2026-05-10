import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'core/theme/app_theme.dart';

////////////////////////////////////////////////////////////
/// CONTROLLER

import 'package:diagfleet_app/features/dashboard/controller/dashboard_controller.dart';

////////////////////////////////////////////////////////////
/// PROVIDERS

import 'package:diagfleet_app/features/auth/providers/role_provider.dart';
import 'package:diagfleet_app/features/auth/providers/permission_provider.dart';

////////////////////////////////////////////////////////////
/// AUTH

import 'package:diagfleet_app/features/auth/screens/login_screen.dart';
import 'package:diagfleet_app/features/auth/screens/splash_screen.dart';
import 'package:diagfleet_app/features/auth/screens/register_screen.dart';

////////////////////////////////////////////////////////////
/// MASTER DASHBOARD

import 'package:diagfleet_app/layout/master_dashboard.dart';

////////////////////////////////////////////////////////////
/// SIMPLE SCREEN

class SimpleScreen extends StatelessWidget {
  final String title;

  const SimpleScreen(
    this.title, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(title),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MAIN

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

////////////////////////////////////////////////////////////
/// APP

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => DashboardController(),
        ),
        ChangeNotifierProvider(
          create: (_) => RoleProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => PermissionProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        home: const SplashScreen(),
        initialRoute: "/splash",
        onUnknownRoute: (_) => MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        ),
        routes: {
          ////////////////////////////////////////////////////
          /// AUTH

          "/splash": (_) => SplashScreen(),

          "/login": (_) => LoginScreen(),

          "/register": (_) => RegisterScreen(),

          ////////////////////////////////////////////////////
          /// ADMIN DASHBOARD

          "/admin": (context) {
            final role = context.watch<RoleProvider>().role ?? "ADM";

            return MasterDashboard(
              role: role,
            );
          },

          ////////////////////////////////////////////////////
          /// ADMIN MODULE FALLBACKS

          "/users": (_) => const SimpleScreen("User Management"),
          "/approvals": (_) => const SimpleScreen("Approvals"),
          "/territories": (_) => const SimpleScreen("Territory Management"),
          "/finance": (_) => const SimpleScreen("Finance & Accounting"),
          "/reports": (_) => const SimpleScreen("Reports & Analytics"),
          "/settings": (_) => const SimpleScreen("Settings"),

          ////////////////////////////////////////////////////
          /// OTHER ROLES

          "/state_head": (_) => const SimpleScreen(
                "State Head",
              ),

          "/district_head": (_) => const SimpleScreen(
                "District Head",
              ),

          "/bde": (_) => const SimpleScreen(
                "BDE",
              ),

          "/service_point": (_) => const SimpleScreen(
                "Service Point",
              ),

          "/health_mitra": (_) => const SimpleScreen(
                "Health Mitra",
              ),

          "/lab": (_) => const SimpleScreen(
                "Lab",
              ),
        },
      ),
    );
  }
}
