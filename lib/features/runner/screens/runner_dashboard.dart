import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../tracking/screens/map_screen.dart';
import '../../tracking/services/runner_location_service.dart';
import 'package:diagfleet_app/features/runner/services/batch_service.dart';
import 'package:diagfleet_app/features/runner/utils/route_optimizer.dart';
import 'package:diagfleet_app/features/tracking/services/route_service.dart';

class RunnerDashboard extends StatefulWidget {
  final String runnerId;

  const RunnerDashboard({super.key, required this.runnerId});

  @override
  State<RunnerDashboard> createState() => _RunnerDashboardState();
}

class _RunnerDashboardState extends State<RunnerDashboard> {

  List<Map<String, dynamic>> optimizedStops = [];
  bool loadingRoute = false;

  @override
  void initState() {
    super.initState();

    /// 🔥 LIVE TRACKING
    RunnerLocationService().startTracking(widget.runnerId);

    /// 🔥 LOAD BATCH ROUTE
    loadBatchAndRoute();
  }

  /// 🔥 MAIN AI FLOW
  Future<void> loadBatchAndRoute() async {
    setState(() => loadingRoute = true);

    double runnerLat = 29.60;
    double runnerLng = 77.00;

    /// 🔥 1) GET BATCH
    final batchDocs = await BatchService()
        .getNearbyBookings(runnerLat, runnerLng);

    final stops = batchDocs.map((d) {
      final data = d.data() as Map<String, dynamic>;
      return {
        "lat": data['lat'],
        "lng": data['lng'],
        "priority": data['priority'] ?? "Normal",
        "doc": d,
      };
    }).toList();

    /// 🔥 2) OPTIMIZE ROUTE
    final orderedStops = RouteOptimizer().optimize(
      runnerLat,
      runnerLng,
      stops,
    );

    /// 🔥 3) AUTO ASSIGN
    for (var stop in orderedStops) {
      final doc = stop['doc'] as QueryDocumentSnapshot;

      await doc.reference.update({
        "runnerId": widget.runnerId,
        "runnerName": "Runner",
        "pickupStatus": "Assigned",
      });
    }

    /// 🔥 4) OPTIONAL ROUTE FETCH (ETA)
    await RouteService().getMultiStopRoute(
      runnerLat,
      runnerLng,
      orderedStops,
    );

    setState(() {
      optimizedStops = orderedStops;
      loadingRoute = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Runner AI Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadBatchAndRoute,
          )
        ],
      ),

      body: Column(
        children: [

          /// 🔥 AI ROUTE PANEL
          if (loadingRoute)
            const LinearProgressIndicator(),

          if (optimizedStops.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.blue.shade50,
              child: Column(
                children: optimizedStops.asMap().entries.map((entry) {

                  int i = entry.key;
                  var stop = entry.value;

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text("${i + 1}"),
                    ),
                    title: Text("Stop ${i + 1}"),
                    subtitle: Text(
                      "Lat: ${stop['lat']} | Lng: ${stop['lng']}",
                    ),
                  );

                }).toList(),
              ),
            ),

          /// 🔥 BOOKINGS LIST
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('bookings')
                  .where('pickupStatus', whereIn: ["Ready", "Assigned"])
                  .snapshots(),
              builder: (context, snap) {

                if (!snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snap.data!.docs;

                if (docs.isEmpty) {
                  return const Center(child: Text("No pickups"));
                }

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, i) {

                    final doc = docs[i];
                    final b = doc.data() as Map<String, dynamic>;

                    final isAssigned =
                        b['runnerId'] == widget.runnerId;

                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: ListTile(

                        title: Text(b['fullName'] ?? ""),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("📍 ${b['village'] ?? ""}"),
                            Text("🏥 ${b['labName'] ?? ""}"),
                          ],
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            /// 📍 MAP (UPGRADED AI ROUTE)
IconButton(
  icon: const Icon(Icons.map),
  onPressed: () {

    if (optimizedStops.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No route generated")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MapScreen(
          runnerId: widget.runnerId,
          stops: optimizedStops, // 🔥 AI ROUTE
        ),
      ),
    );
  },
),

                            /// ACCEPT
                            if (!isAssigned)
                              IconButton(
                                icon: const Icon(Icons.check,
                                    color: Colors.blue),
                                onPressed: () async {
                                  await doc.reference.update({
                                    "runnerId": widget.runnerId,
                                    "pickupStatus": "Assigned",
                                  });
                                },
                              ),

                            /// PICKED
                            if (isAssigned)
                              IconButton(
                                icon: const Icon(Icons.inventory,
                                    color: Colors.orange),
                                onPressed: () async {
                                  await doc.reference.update({
                                    "status": "In Transit",
                                  });
                                },
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}