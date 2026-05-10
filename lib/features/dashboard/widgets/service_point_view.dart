import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:diagfleet_app/widgets/sidebar.dart';

class ServicePointDashboard extends StatefulWidget {
  const ServicePointDashboard({super.key});

  @override
  State<ServicePointDashboard> createState() =>
      _ServicePointDashboardState();
}

class _ServicePointDashboardState extends State<ServicePointDashboard> {

  final bookings = FirebaseFirestore.instance.collection("bookings");

  String uid = "";
  String selectedMenu = "Dashboard"; // ✅ NEW

  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 800;

  @override
  void initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser!.uid;
  }

  // 🔥 ADD BOOKING
  Future addBooking() async {
    TextEditingController name = TextEditingController();
    TextEditingController mobile = TextEditingController();
    TextEditingController test = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("New Booking"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Patient Name")),
            TextField(controller: mobile, decoration: const InputDecoration(labelText: "Mobile")),
            TextField(controller: test, decoration: const InputDecoration(labelText: "Test")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await bookings.add({
                "patientName": name.text,
                "mobile": mobile.text,
                "testName": test.text,
                "status": "pending",
                "createdAt": FieldValue.serverTimestamp(),
                "servicePointId": uid,
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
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
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16)),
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

        const Text("Service Point Dashboard",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        const SizedBox(height: 15),

        ElevatedButton(
          onPressed: addBooking,
          child: const Text("+ New Booking"),
        ),

        const SizedBox(height: 15),

        // KPI
        SizedBox(
          height: 100,
          child: StreamBuilder<QuerySnapshot>(
            stream: bookings
                .where("servicePointId", isEqualTo: uid)
                .snapshots(),
            builder: (context, snap) {

              if (!snap.hasData) return const CircularProgressIndicator();

              final docs = snap.data!.docs;

              int total = docs.length;
              int pending = docs.where((d) => d['status'] == "pending").length;
              int done = docs.where((d) => d['status'] == "collected").length;

              return ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  kpi("Bookings", "$total"),
                  kpi("Pending", "$pending"),
                  kpi("Completed", "$done"),
                ],
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        const Text("My Bookings",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

        const SizedBox(height: 10),

        // LIST
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: bookings
                .where("servicePointId", isEqualTo: uid)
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(data['patientName'] ?? "",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text(data['mobile'] ?? ""),
                            Text("Test: ${data['testName']}"),
                            Text("Status: ${data['status']}"),
                          ],
                        ),

                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await bookings.doc(b.id).delete();
                          },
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

      case "Create Booking":
        return dashboard();

      case "My Bookings":
        return dashboard();

      case "Reports":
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
                role: "SP",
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

      appBar: mobile ? AppBar(title: const Text("Service Point")) : null,

      body: Row(
        children: [

          // 🔥 DESKTOP SIDEBAR
          if (!mobile)
            Sidebar(
              role: "SP",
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