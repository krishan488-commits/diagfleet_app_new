import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diagfleet_app/screens/patient/patient_registration.dart';

class PatientSearchScreen extends StatefulWidget {
  const PatientSearchScreen({super.key});

  @override
  State<PatientSearchScreen> createState() => _PatientSearchScreenState();
}

class _PatientSearchScreenState extends State<PatientSearchScreen> {

  final mobileCtrl = TextEditingController();

  Future<void> searchPatient() async {
    final mobile = mobileCtrl.text.trim();

    if (mobile.isEmpty) {
      _error("Enter mobile number");
      return;
    }

    final query = await FirebaseFirestore.instance
        .collection("patients")
        .where("mobile", isEqualTo: mobile)
        .get();

    if (query.docs.isNotEmpty) {
      // ✅ EXISTING PATIENT
      final data = query.docs.first.data();

      Navigator.pushNamed(
        context,
        "/booking",
        arguments: data,
      );

    } else {
      // ❌ NEW PATIENT
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PatientRegistrationScreen(mobile: mobile),
        ),
      );
    }
  }

  void _error(String msg){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Patient")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: mobileCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Enter Mobile Number",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: searchPatient,
              child: const Text("Search"),
            )
          ],
        ),
      ),
    );
  }
}