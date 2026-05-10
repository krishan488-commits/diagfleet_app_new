import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diagfleet_app/services/recommendation_service.dart';

class ResultScreen extends StatelessWidget {
  final RecommendationResult result;
  final Map<String, dynamic> patient;

  const ResultScreen({
    super.key,
    required this.result,
    required this.patient,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(title: const Text("Recommendation Result")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🧪 TEST LIST
            _card("Recommended Tests", Column(
              children: result.tests
                  .map((t) => ListTile(title: Text(t)))
                  .toList(),
            )),

            // 🚨 PRIORITY
            _card("Priority", Text(
              result.priority,
              style: TextStyle(
                color: result.priority == "Urgent"
                    ? Colors.red
                    : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            )),

            // 💡 NOTE
            _card("Advice", Text(result.note)),

            // 📦 PACKAGE
            _card("Suggested Package", Text(result.package)),

            const Spacer(),

            // 🔘 ACTION BUTTONS
            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      await _createBooking(context);
                    },
                    child: const Text("Book Test"),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Shared to WhatsApp")),
                      );
                    },
                    child: const Text("Share"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _card(String title, Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  // 🔥 FIRESTORE BOOKING
  Future<void> _createBooking(BuildContext context) async {
    await FirebaseFirestore.instance.collection("bookings").add({
      "patientName": patient["name"],
      "age": patient["age"],
      "tests": result.tests,
      "status": "pending",
      "createdAt": DateTime.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Booking Created")),
    );

    Navigator.pop(context);
  }
}