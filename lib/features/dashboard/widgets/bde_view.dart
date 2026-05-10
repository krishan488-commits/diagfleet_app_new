import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:diagfleet_app/widgets/sidebar.dart';

class BdeDashboard extends StatefulWidget {
  const BdeDashboard({super.key});

  @override
  State<BdeDashboard> createState() => _BdeDashboardState();
}

class _BdeDashboardState extends State<BdeDashboard> {

  final leads = FirebaseFirestore.instance.collection("leads");

  String uid = "";
  String selectedMenu = "Dashboard"; // ✅ NEW

  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 800;

  @override
  void initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser!.uid;
  }

  // 🔥 ADD LEAD
  Future addLead() async {
    TextEditingController name = TextEditingController();
    TextEditingController mobile = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Lead"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: mobile, decoration: const InputDecoration(labelText: "Mobile")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await leads.add({
                "name": name.text,
                "mobile": mobile.text,
                "status": "new",
                "createdAt": FieldValue.serverTimestamp(),
                "createdBy": uid,
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  // 🔥 CONVERT LEAD
  Future convertLead(String id) async {
    await leads.doc(id).update({"status": "converted"});
  }

  // 🔥 KPI
  Widget kpi(String title, String value) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(title),
        ],
      ),
    );
  }

  // 🔥 DASHBOARD
  Widget dashboard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text("BDE Dashboard",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        const SizedBox(height: 15),

        ElevatedButton(
          onPressed: addLead,
          child: const Text("+ Add Lead"),
        ),

        const SizedBox(height: 15),

        // KPI
        SizedBox(
          height: 100,
          child: StreamBuilder<QuerySnapshot>(
            stream: leads.where("createdBy", isEqualTo: uid).snapshots(),
            builder: (context, snap) {

              if (!snap.hasData) return const CircularProgressIndicator();

              final docs = snap.data!.docs;

              int total = docs.length;
              int converted = docs.where((d) => d['status'] == "converted").length;
              int pending = docs.where((d) => d['status'] != "converted").length;

              return ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  kpi("Leads", "$total"),
                  kpi("Converted", "$converted"),
                  kpi("Pending", "$pending"),
                ],
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        const Text("My Leads",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

        const SizedBox(height: 10),

        // LIST
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: leads
                .where("createdBy", isEqualTo: uid)
                .orderBy("createdAt", descending: true)
                .snapshots(),
            builder: (context, snap) {

              if (!snap.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final docs = snap.data!.docs;

              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (context, index) {

                  final l = docs[index];
                  final data = l.data() as Map<String, dynamic>;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(data['name'] ?? ""),
                            Text(data['mobile'] ?? ""),
                            Text("Status: ${data['status']}"),
                          ],
                        ),

                        ElevatedButton(
                          onPressed: () => convertLead(l.id),
                          child: const Text("Convert"),
                        )
                      ],
                    ),
                  );
                },
              );
            },
          ),
        )
      ],
    );
  }

  // 🔥 MENU ROUTING
  Widget getScreen() {
    switch (selectedMenu) {

      case "Dashboard":
        return dashboard();

      case "Leads":
        return dashboard();

      case "Bookings":
        return dashboard();

      default:
        return const Center(child: Text("Coming Soon"));
    }
  }

  @override
  Widget build(BuildContext context) {

    final mobile = isMobile(context);

    return Scaffold(

      // 🔥 MOBILE
      drawer: mobile
          ? Drawer(
              child: Sidebar(
                role: "BDE",
                selectedMenu: selectedMenu,
                onMenuSelect: (menu) {
                  setState(() {
                    selectedMenu = menu;
                  });
                  Navigator.pop(context);
                },
              ),
            )
          : null,

      appBar: mobile ? AppBar(title: const Text("BDE")) : null,

      body: Row(
        children: [

          // 🔥 DESKTOP SIDEBAR
          if (!mobile)
            Sidebar(
              role: "BDE",
              selectedMenu: selectedMenu,
              onMenuSelect: (menu) {
                setState(() {
                  selectedMenu = menu;
                });
              },
            ),

          // 🔥 CONTENT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: getScreen(),
            ),
          )
        ],
      ),
    );
  }
}