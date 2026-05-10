import 'package:flutter/material.dart';

class PhleboDashboard extends StatefulWidget {
  final String phleboId;

  const PhleboDashboard({
    super.key,
    required this.phleboId,
  });

  @override
  State<PhleboDashboard> createState() => _PhleboDashboardState();
}

class _PhleboDashboardState extends State<PhleboDashboard> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final phleboId = widget.phleboId;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      // 🔥 APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFF7B1FA2),
        title: Text("Welcome, Phlebo ($phleboId)"),
        actions: const [
          Icon(Icons.notifications_none),
          SizedBox(width: 12),
        ],
      ),

      // 🔥 BODY
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔥 KPI STRIP
            Row(
              children: [
                _kpi("Pending", "3", Colors.orange),
                const SizedBox(width: 10),
                _kpi("Completed", "5", Colors.green),
                const SizedBox(width: 10),
                _kpi("Delayed", "1", Colors.red),
              ],
            ),

            const SizedBox(height: 20),

            // 🔥 TITLE
            const Text(
              "Today's Tasks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // 🔥 TASK LIST
            Expanded(
              child: ListView(
                children: [
                  _taskCard(
                    name: "Sunita Devi",
                    test: "CBC + Sugar",
                    time: "10:30 AM",
                    distance: "2.5 km",
                    status: "urgent",
                  ),
                  _taskCard(
                    name: "Krishan",
                    test: "LFT",
                    time: "11:15 AM",
                    distance: "4 km",
                    status: "normal",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // 🔥 FLOATING ACTION
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF7B1FA2),
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      // 🔥 BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFF7B1FA2),
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.list), label: "Tasks"),
          BottomNavigationBarItem(
              icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory), label: "Inventory"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // 🔥 KPI CARD
  Widget _kpi(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // 🔥 TASK CARD
  Widget _taskCard({
    required String name,
    required String test,
    required String time,
    required String distance,
    required String status,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 🔥 TOP ROW
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              if (status == "urgent")
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    "URGENT",
                    style: TextStyle(color: Colors.red, fontSize: 10),
                  ),
                )
            ],
          ),

          const SizedBox(height: 6),

          Text("🧪 $test"),
          Text("⏱ $time"),
          Text("📍 $distance"),

          const SizedBox(height: 10),

          // 🔥 ACTIONS
          Row(
            children: [

              IconButton(
                icon: const Icon(Icons.call, color: Colors.green),
                onPressed: () {},
              ),

              IconButton(
                icon: const Icon(Icons.location_on, color: Colors.red),
                onPressed: () {},
              ),

              const Spacer(),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7B1FA2),
                ),
                onPressed: () {},
                child: const Text("Collect"),
              )
            ],
          )
        ],
      ),
    );
  }
}