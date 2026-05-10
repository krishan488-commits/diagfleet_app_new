import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PatientDetailScreen extends StatelessWidget {
  final String patientId;
  final String name;
  final String mobile;

  const PatientDetailScreen({
    super.key,
    required this.patientId,
    required this.name,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    final db = FirebaseFirestore.instance;

    return Scaffold(
      appBar: AppBar(title: const Text("Patient Details")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔹 PATIENT INFO
            Card(
              child: ListTile(
                title: Text(name),
                subtitle: Text("Mobile: $mobile"),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 ACTION BUTTONS
            Row(
              children: [

                // HISTORY BUTTON
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PatientHistoryScreen(
                            patientId: patientId,
                          ),
                        ),
                      );
                    },
                    child: const Text("History"),
                  ),
                ),

                const SizedBox(width: 10),

                // NEW BOOKING BUTTON
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        "/booking",
                        arguments: patientId, // 🔥 pass patientId
                      );
                    },
                    child: const Text("Create Booking"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ================= HISTORY SCREEN =================

class PatientHistoryScreen extends StatelessWidget {
  final String patientId;

  const PatientHistoryScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final db = FirebaseFirestore.instance;

    return Scaffold(
      appBar: AppBar(title: const Text("Booking History")),

      body: StreamBuilder(
        stream: db
            .collection("bookings")
            .where("patientId", isEqualTo: patientId)
            .snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No history found"));
          }

          return ListView(
            children: docs.map((doc) {
              var data = doc.data();

              return Card(
                child: ListTile(
                  title: Text("₹${data['totalAmount']}"),
                  subtitle: Text(data['status']),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}