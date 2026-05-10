import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diagfleet_app/widgets/sidebar.dart';

class FinanceDashboard extends StatefulWidget {
  const FinanceDashboard({super.key});

  @override
  State<FinanceDashboard> createState() => _FinanceDashboardState();
}

class _FinanceDashboardState extends State<FinanceDashboard> {

  final bookings = FirebaseFirestore.instance.collection("bookings");

  String selectedMenu = "Dashboard";

  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 800;

  // 🔥 KPI CARD
  Widget kpi(String title, String value) {
    return Container(
      width: 150,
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
                  fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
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

        const Text("Finance Dashboard",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        const SizedBox(height: 15),

        // 🔥 KPI
        SizedBox(
          height: 100,
          child: StreamBuilder<QuerySnapshot>(
            stream: bookings.snapshots(),
            builder: (context, snap) {

              if (!snap.hasData) return const CircularProgressIndicator();

              final docs = snap.data!.docs;

              double totalRevenue = 0;
              int totalBookings = docs.length;

              for (var d in docs) {
                final data = d.data() as Map<String, dynamic>;
                totalRevenue += (data['amount'] ?? 0);
              }

              return ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  kpi("Bookings", "$totalBookings"),
                  kpi("Revenue", "₹${totalRevenue.toStringAsFixed(0)}"),
                ],
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        const Text("Transactions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

        const SizedBox(height: 10),

        // 🔥 TRANSACTION LIST
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: bookings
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
                            Text(data['patientName'] ?? "No Name"),
                            Text("Amount: ₹${data['amount'] ?? 0}"),
                            Text("Status: ${data['status']}"),
                          ],
                        ),

                        Text(
                          "₹${data['amount'] ?? 0}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold),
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

      case "Revenue":
        return dashboard();

      case "Transactions":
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
                role: "FIN",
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

      appBar: mobile ? AppBar(title: const Text("Finance")) : null,

      body: Row(
        children: [

          // 🔥 DESKTOP SIDEBAR
          if (!mobile)
            Sidebar(
              role: "FIN",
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