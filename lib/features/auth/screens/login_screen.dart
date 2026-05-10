import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  bool isLoading = false;
  bool resetLoading = false;
  bool obscure = true;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  /// 🔥 ROLE REDIRECT
  void redirectUser(String role, String uid) {
    switch (role) {
      case "ADM":
        Navigator.pushReplacementNamed(context, "/admin");
        break;

      case "SH":
        Navigator.pushReplacementNamed(context, "/state_head");
        break;

      case "DH":
        Navigator.pushReplacementNamed(context, "/district_head");
        break;

      case "BDE":
        Navigator.pushReplacementNamed(context, "/bde");
        break;

      case "SP":
        Navigator.pushReplacementNamed(context, "/service_point");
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

      case "HM":
        Navigator.pushReplacementNamed(context, "/health_mitra");
        break;

      case "FIN":
        Navigator.pushReplacementNamed(context, "/finance");
        break;

      case "LAB":
        Navigator.pushReplacementNamed(context, "/lab");
        break;

      default:
        Navigator.pushReplacementNamed(context, "/admin");
    }
  }

  /// 🔥 LOGIN FUNCTION (FIXED)
  Future<void> login() async {
    if (emailCtrl.text.isEmpty || passCtrl.text.isEmpty) {
      _show("Enter email & password");
      return;
    }

    setState(() => isLoading = true);

    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailCtrl.text.trim(),
        password: passCtrl.text.trim(),
      );

      final uid = cred.user!.uid;

      final doc =
          await FirebaseFirestore.instance.collection("users").doc(uid).get();

      if (!doc.exists) {
        throw Exception("User profile not found");
      }

      final data = doc.data()!;

      /// 🔥 CORRECT CHECKS (FIXED)
      final isApproved = data["isApproved"] == true;
      final isActive = data["isActive"] == true;
      final isVerified = data["isVerified"] == true;

      if (!isApproved) {
        throw Exception("Wait for admin approval");
      }

      if (!isActive) {
        throw Exception("Account disabled");
      }

      if (!isVerified) {
        throw Exception("Account not verified");
      }

      /// 🔥 ROLE
      String role =
          (data['roleCode'] ?? data['role'] ?? "ADM").toString().trim();

      redirectUser(role, uid);
    } on FirebaseAuthException catch (e) {
      String msg = "Login failed";

      if (e.code == 'user-not-found') msg = "User not found";
      if (e.code == 'wrong-password') msg = "Incorrect password";
      if (e.code == 'invalid-email') msg = "Invalid email";

      _show(msg);
    } catch (e) {
      _show(e.toString().replaceAll("Exception: ", ""));
    }

    setState(() => isLoading = false);
  }

  Future<void> forgotPassword() async {
    final email = emailCtrl.text.trim();

    if (email.isEmpty) {
      _show("Enter your email first");
      return;
    }

    setState(() => resetLoading = true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email,
      );

      _show("Password reset link sent to $email");
    } on FirebaseAuthException catch (e) {
      String msg = "Unable to send reset link";

      if (e.code == 'invalid-email') msg = "Invalid email";
      if (e.code == 'user-not-found') msg = "User not found";

      _show(msg);
    } catch (e) {
      _show(e.toString().replaceAll("Exception: ", ""));
    }

    if (mounted) {
      setState(() => resetLoading = false);
    }
  }

  void _show(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: width > 400 ? 380 : width * 0.9,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 30,
                    color: Colors.black.withOpacity(0.1),
                  )
                ],
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/logo/diagfleet_logo_hd.png',
                    width: 200,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Welcome Back",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Login to continue",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 25),
                  TextField(
                    controller: emailCtrl,
                    decoration: _input("Email", Icons.email),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: passCtrl,
                    obscureText: obscure,
                    decoration: _input("Password", Icons.lock).copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                            obscure ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => obscure = !obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: resetLoading ? null : forgotPassword,
                      child: resetLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text("Forgot password?"),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : login,
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Login"),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () => Navigator.pushNamed(context, "/register"),
                      icon: const Icon(Icons.person_add_alt_1),
                      label: const Text("Create New User"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _input(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: const Color(0xFFF5F7FB),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
