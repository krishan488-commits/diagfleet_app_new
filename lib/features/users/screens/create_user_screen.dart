import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({super.key});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {

  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  String role = "BDE";

  bool canCreateUser = false;
  bool canDeleteUser = false;
  bool canAssignBooking = true;
  bool canViewAnalytics = false;

  bool loading = false;

  Future<void> createUser() async {

    try {
      setState(() => loading = true);

      /// 🔥 1. CREATE AUTH USER
      final cred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
      );

      final uid = cred.user!.uid;

      /// 🔥 2. SAVE FIRESTORE
      await FirebaseFirestore.instance
          .collection("users")
          .doc(uid) // ✅ IMPORTANT
          .set({

        "uid": uid,
        "userId": "USR-${DateTime.now().millisecondsSinceEpoch}",

        "fullName": nameCtrl.text,
        "mobile": mobileCtrl.text,
        "email": emailCtrl.text,

        "role": role,
        "roleCode": role,

        "isActive": true,
        "isApproved": true,
        "isVerified": true,

        "permissions": {
          "canCreateUser": canCreateUser,
          "canDeleteUser": canDeleteUser,
          "canAssignBooking": canAssignBooking,
          "canViewAnalytics": canViewAnalytics,
        },

        "createdAt": FieldValue.serverTimestamp(),
        "updatedAt": FieldValue.serverTimestamp(),
      });

      Navigator.pop(context);

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {

    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(title: const Text("Create User")),

      body: Center(
        child: Container(
          width: isMobile ? double.infinity : 500,
          padding: const EdgeInsets.all(20),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔥 TITLE
                const Text(
                  "User Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 15),

                /// NAME
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                /// MOBILE
                TextField(
                  controller: mobileCtrl,
                  decoration: const InputDecoration(
                    labelText: "Mobile",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                /// EMAIL
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                /// PASSWORD
                TextField(
                  controller: passwordCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                /// ROLE
                DropdownButtonFormField(
                  value: role,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Role",
                  ),
                  items: ["ADM","BDE","PHL","RUN","SP","HM","FIN"]
                      .map((e)=>DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v)=>setState(()=>role=v.toString()),
                ),

                const SizedBox(height: 20),

                /// 🔥 PERMISSIONS
                const Text(
                  "Permissions",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SwitchListTile(
                  title: const Text("Create User"),
                  value: canCreateUser,
                  onChanged: (v)=>setState(()=>canCreateUser=v),
                ),

                SwitchListTile(
                  title: const Text("Delete User"),
                  value: canDeleteUser,
                  onChanged: (v)=>setState(()=>canDeleteUser=v),
                ),

                SwitchListTile(
                  title: const Text("Assign Booking"),
                  value: canAssignBooking,
                  onChanged: (v)=>setState(()=>canAssignBooking=v),
                ),

                SwitchListTile(
                  title: const Text("View Analytics"),
                  value: canViewAnalytics,
                  onChanged: (v)=>setState(()=>canViewAnalytics=v),
                ),

                const SizedBox(height: 20),

                /// 🔥 BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: loading ? null : createUser,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Create User"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}