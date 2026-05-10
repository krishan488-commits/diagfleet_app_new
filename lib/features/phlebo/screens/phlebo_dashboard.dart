import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PhleboDashboard extends StatelessWidget {
  final String phleboId;

  const PhleboDashboard({super.key, required this.phleboId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Bookings")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('bookings')
            .where('phleboId', isEqualTo: phleboId)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snap.hasData || snap.data!.docs.isEmpty) {
            return const Center(child: Text("No assigned bookings"));
          }

          final docs = snap.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final doc = docs[i];
              final b = doc.data() as Map<String, dynamic>;

              final status = b['status'] ?? '';
              final pickupStatus = b['pickupStatus'] ?? '';

              return Card(
                margin: const EdgeInsets.all(10),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// 👤 NAME
                      Text(
                        b['fullName'] ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text("📞 ${b['mobile'] ?? ''}"),
                      Text("📍 ${b['village'] ?? ''}"),
                      Text("🧪 ${(b['tests'] ?? []).length} Tests"),
                      Text("⏱ ${b['timeSlot'] ?? ''}"),

                      const SizedBox(height: 8),

                      /// 🔥 STATUS CHIP
                      Row(
                        children: [
                          Chip(
                            label: Text(status),
                            backgroundColor: _statusColor(status),
                          ),
                          const SizedBox(width: 8),
                          if (pickupStatus.isNotEmpty)
                            Chip(
                              label: Text(pickupStatus),
                              backgroundColor: Colors.blue.shade100,
                            ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      /// 🔥 ACTION BUTTONS
                      Wrap(
                        spacing: 8,
                        children: [

                          /// 📦 COLLECT SAMPLE
                          if (status == "Assigned")
                            ElevatedButton.icon(
                              icon: const Icon(Icons.medical_services),
                              label: const Text("Collect"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                              ),
                              onPressed: () async {
                                await doc.reference.update({
                                  "status": "Sample Collected",

                                  /// 🔥 PICKUP INIT
                                  "pickupStatus": "Pending",
                                  "pickupAssigned": false,

                                  /// 🔥 TRACKING FIELDS
                                  "pickedAt": null,
                                  "inTransitAt": null,
                                  "deliveredAt": null,

                                  /// 🔥 TIMESTAMP
                                  "collectedAt":
                                      FieldValue.serverTimestamp(),
                                  "updatedAt":
                                      FieldValue.serverTimestamp(),
                                });
                              },
                            ),

                          /// 🚚 READY FOR RUNNER
                          if (status == "Sample Collected" &&
                              pickupStatus == "Pending")
                            ElevatedButton.icon(
                              icon: const Icon(Icons.local_shipping),
                              label: const Text("Ready Pickup"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                              ),
                              onPressed: () async {
                                await doc.reference.update({
                                  "pickupStatus": "Ready",
                                  "pickupAssigned": false,
                                  "updatedAt":
                                      FieldValue.serverTimestamp(),
                                });
                              },
                            ),

                          /// ✅ COMPLETE (fallback)
                          if (status != "Completed")
                            ElevatedButton.icon(
                              icon: const Icon(Icons.check_circle),
                              label: const Text("Complete"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              onPressed: () async {
                                await doc.reference.update({
                                  "status": "Completed",
                                  "completedAt":
                                      FieldValue.serverTimestamp(),
                                });
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// 🎨 STATUS COLOR
  Color _statusColor(String status) {
    switch (status) {
      case "Assigned":
        return Colors.orange.shade200;
      case "Sample Collected":
        return Colors.blue.shade200;
      case "Completed":
        return Colors.green.shade200;
      default:
        return Colors.grey.shade300;
    }
  }
}