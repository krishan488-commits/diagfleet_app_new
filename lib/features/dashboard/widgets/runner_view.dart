import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:diagfleet_app/widgets/sidebar.dart';

class RunnerDashboard extends StatefulWidget {
  final String runnerId;

  const RunnerDashboard({super.key, required this.runnerId});

  @override
  State<RunnerDashboard> createState() => _RunnerDashboardState();
}

class _RunnerDashboardState extends State<RunnerDashboard> {

  final bookings = FirebaseFirestore.instance.collection("bookings");

  String selectedMenu = "Dashboard"; // ✅ NEW

  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 800;

  // 🔥 STATUS UPDATE
  Future updateStatus(String id, String status) async {
    await bookings.doc(id).update({"status": status});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Updated: $status")),
    );
  }

  // 🔥 KPI CARD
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
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 5),
          Text(title),
        ],
      ),
    );
  }

  // 🔥 DASHBOARD UI
  Widget dashboard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text("Runner Dashboard",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        const SizedBox(height: 15),

        // KPI
        SizedBox(
          height: 100,
          child: StreamBuilder<QuerySnapshot>(
            stream: bookings
                .where("runnerId", isEqualTo: widget.runnerId)
                .snapshots(),
            builder: (context, snap) {

              if (!snap.hasData) return const CircularProgressIndicator();

              final docs = snap.data!.docs;

              int total = docs.length;
              int assigned = docs.where((d) => d['status'] == "assigned").length;
              int picked = docs.where((d) => d['status'] == "picked").length;
              int delivered = docs.where((d) => d['status'] == "delivered").length;

              return ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  kpi("Total", "$total"),
                  kpi("Assigned", "$assigned"),
                  kpi("Picked", "$picked"),
                  kpi("Delivered", "$delivered"),
                ],
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        const Text("Assigned Pickups",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

        const SizedBox(height: 10),

        // LIST
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: bookings
                .where("runnerId", isEqualTo: widget.runnerId)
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

                  final b = docs[index];
                  final data = b.data() as Map<String, dynamic>;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(data['patientName'] ?? "",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold)),

                        Text(data['mobile'] ?? ""),
                        Text("Address: ${data['address'] ?? ""}"),
                        Text("Status: ${data['status']}"),

                        const SizedBox(height: 10),

                        Row(
                          children: [

                            if (data['status'] == "assigned")
                              ElevatedButton(
                                onPressed: () =>
                                    updateStatus(b.id, "picked"),
                                child: const Text("Pick"),
                              ),

                            const SizedBox(width: 5),

                            if (data['status'] == "picked")
                              ElevatedButton(
                                onPressed: () =>
                                    updateStatus(b.id, "delivered"),
                                child: const Text("Deliver"),
                              ),
                          ],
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

  // 🔥 MENU BASED SCREEN SWITCH
  Widget getScreen() {
    switch (selectedMenu) {

      case "Dashboard":
        return dashboard();

      case "Pickup Tasks":
        return dashboard();

      case "Delivery Tasks":
        return dashboard();

      default:
        return const Center(child: Text("Coming Soon"));
    }
  }

  @override
  Widget build(BuildContext context) {

    final mobile = isMobile(context);

    return Scaffold(

      // 🔥 MOBILE DRAWER
      drawer: mobile
          ? Drawer(
              child: Sidebar(
                role: "RUN",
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

      appBar: mobile ? AppBar(title: const Text("Runner")) : null,

      body: Row(
        children: [

          // 🔥 DESKTOP SIDEBAR
          if (!mobile)
            Sidebar(
              role: "RUN",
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