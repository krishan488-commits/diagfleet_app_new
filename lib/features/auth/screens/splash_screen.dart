import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import 'package:diagfleet_app/features/auth/providers/role_provider.dart';
import 'package:diagfleet_app/features/auth/providers/permission_provider.dart';
import 'package:diagfleet_app/features/auth/models/permission_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    initApp();
  }

  Future<void> initApp() async {
    debugPrint("🔥 Splash started");

    await Future.delayed(const Duration(seconds: 2));

    final user = FirebaseAuth.instance.currentUser;

    debugPrint("👤 User: ${user?.uid}");

    /// ❌ NOT LOGGED IN
    if (user == null) {
      _go("/login");
      return;
    }

    try {
      final docRef = FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid);

      final doc = await docRef.get().timeout(
        const Duration(seconds: 5),
      );

      if (!doc.exists || doc.data() == null) {
        debugPrint("❌ User not found");
        _go("/login");
        return;
      }

      final data = doc.data()!;

      debugPrint("✅ USER DATA: $data");

      /// 🔐 STATUS CHECK
      if (data["isActive"] != true ||
          data["isApproved"] != true ||
          data["isVerified"] != true) {
        debugPrint("❌ User blocked");
        _go("/login");
        return;
      }

      /// 🔥 ROLE
      final role = (data["roleCode"] ?? "").toString().trim();

      if (role.isEmpty) {
        debugPrint("❌ Role empty");
        _go("/login");
        return;
      }

      context.read<RoleProvider>().setRole(role);

      /// 🔥 PERMISSIONS (SAFE)
      final permMap =
          (data["permissions"] as Map<String, dynamic>?) ?? {};

      final permissions = PermissionModel.fromMap(permMap);

      context.read<PermissionProvider>().setPermission(permissions);

      /// 🔄 LAST LOGIN UPDATE (SAFE FIRE & FORGET)
      docRef.update({
        "lastLoginAt": FieldValue.serverTimestamp()
      }).catchError((e) {
        debugPrint("⚠️ Last login update failed: $e");
      });

      /// 🚀 REDIRECT
      redirectUser(role, user.uid);

    } catch (e) {
      debugPrint("🔥 Splash Error: $e");
      _go("/login");
    }
  }

  ////////////////////////////////////////////////////////////

  /// 🔥 SAFE NAVIGATION (NO DOUBLE NAV)
  void _go(String route) {
    if (!mounted || _navigated) return;

    _navigated = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacementNamed(context, route);
    });
  }

  ////////////////////////////////////////////////////////////

  /// 🔥 ROLE BASE REDIRECT
  void redirectUser(String role, String uid) {
    if (!mounted || _navigated) return;

    _navigated = true;

    switch (role) {

      case "ADM":
        _go("/admin");
        break;

      case "SH":
        _go("/state_head");
        break;

      case "DH":
        _go("/district_head");
        break;

      case "BDE":
        _go("/bde");
        break;

      case "PHL":
        Navigator.pushReplacementNamed(
          context,
          "/phlebo",
          arguments: {"phleboId": uid},
        );
        break;

      case "RUN":
        Navigator.pushReplacementNamed(
          context,
          "/runner",
          arguments: {"runnerId": uid},
        );
        break;

      case "SP":
        _go("/service_point");
        break;

      case "HM":
        _go("/health_mitra");
        break;

      case "FIN":
        _go("/finance");
        break;

      default:
        _go("/login");
    }
  }

  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Image.asset(
                'assets/logo/diagfleet_logo_hd.png',
                width: 180,
              ),

              const SizedBox(height: 20),

              const CircularProgressIndicator(color: Colors.white),

              const SizedBox(height: 10),

              const Text(
                "Loading...",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}