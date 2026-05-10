import 'package:flutter/material.dart';
import '../../services/database_service.dart';
import '../booking/booking_screen.dart';

class PatientForm extends StatefulWidget {
  const PatientForm({super.key});

  @override
  State<PatientForm> createState() => _PatientFormState();
}

class _PatientFormState extends State<PatientForm> {

  final TextEditingController name = TextEditingController();
  final TextEditingController mobile = TextEditingController();
  final TextEditingController age = TextEditingController();

  String gender = "Male";
  String patientType = "NEW";

  void checkPatient() {

    var existing = DatabaseService.patients.firstWhere(
      (p) => p['mobile'] == mobile.text,
      orElse: () => {},
    );

    setState(() {
      patientType = existing.isNotEmpty ? "REPEAT" : "NEW";
    });
  }

  void savePatient() {

    if (name.text.isEmpty ||
        mobile.text.length != 10 ||
        age.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fill all details correctly")),
      );
      return;
    }

    String patientId = "PT-${DateTime.now().millisecondsSinceEpoch}";

    Map<String, dynamic> patient = {
      "id": patientId,
      "name": name.text,
      "mobile": mobile.text,
      "age": age.text,
      "gender": gender,
    };

    DatabaseService.patients.add(patient);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Saved: $patientType Patient")),
    );

    // 👉 Navigate to booking
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookingScreen(patient: patient),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Patient Registration")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: "Name"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: mobile,
              keyboardType: TextInputType.phone,
              onChanged: (val) => checkPatient(),
              decoration: const InputDecoration(labelText: "Mobile"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: age,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Age"),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField(
              value: gender,
              items: ["Male", "Female"]
                  .map((g) => DropdownMenuItem(
                        value: g,
                        child: Text(g),
                      ))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  gender = val!;
                });
              },
              decoration: const InputDecoration(labelText: "Gender"),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(10),
              color: patientType == "NEW"
                  ? Colors.green.shade100
                  : Colors.orange.shade100,
              child: Text(
                "Patient Type: $patientType",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: savePatient,
              child: const Text("Save & Continue to Booking"),
            ),
          ],
        ),
      ),
    );
  }
}