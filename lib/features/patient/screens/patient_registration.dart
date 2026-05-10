import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PatientRegistrationScreen extends StatefulWidget {
  final String mobile;

  const PatientRegistrationScreen({super.key, required this.mobile});

  @override
  State<PatientRegistrationScreen> createState() =>
      _PatientRegistrationScreenState();
}

class _PatientRegistrationScreenState
    extends State<PatientRegistrationScreen> {

  final nameCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final villageCtrl = TextEditingController();

  late TextEditingController mobileCtrl;

  String gender = "Male";
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    // 🔥 MOBILE FIX
    mobileCtrl = TextEditingController(text: widget.mobile);
  }

  // 🔥 SAVE FUNCTION
  Future<void> savePatient() async {
    final name = nameCtrl.text.trim();
    final age = ageCtrl.text.trim();
    final village = villageCtrl.text.trim();
    final mobile = mobileCtrl.text.trim();

    if (name.isEmpty) {
      _error("Enter patient name");
      return;
    }

    setState(() => isLoading = true);

    try {
      // 🔍 CHECK DUPLICATE (SAFETY)
      final existing = await FirebaseFirestore.instance
          .collection("patients")
          .where("mobile", isEqualTo: mobile)
          .get();

      Map<String, dynamic> patientData;

      if (existing.docs.isNotEmpty) {
        // ✅ EXISTING PATIENT
        patientData = existing.docs.first.data();
      } else {
        // ❌ NEW PATIENT → SAVE
        final doc = await FirebaseFirestore.instance
            .collection("patients")
            .add({
          "name": name,
          "age": age,
          "gender": gender,
          "mobile": mobile,
          "village": village,
          "createdAt": DateTime.now(),
          "status": "active",
        });

        patientData = {
          "name": name,
          "age": age,
          "mobile": mobile,
          "village": village,
          "patientId": doc.id,
        };
      }

      // 🔥 GO TO BOOKING
      Navigator.pushNamed(
        context,
        "/booking",
        arguments: patientData,
      );

    } catch (e) {
      _error("Error saving patient");
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),

      appBar: AppBar(
        title: const Text("New Patient"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔷 FORM CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [

                  _input(nameCtrl, "Full Name"),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(child: _input(ageCtrl, "Age")),
                      const SizedBox(width: 10),
                      Expanded(child: _dropdown()),
                    ],
                  ),

                  const SizedBox(height: 12),

                  _input(villageCtrl, "Village"),

                  const SizedBox(height: 12),

                  // 🔒 MOBILE FIELD
                  TextField(
                    controller: mobileCtrl,
                    enabled: false,
                    decoration: InputDecoration(
                      labelText: "Mobile Number",
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔘 BUTTON
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: isLoading ? null : savePatient,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Save & Continue",
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Patient will be redirected to booking",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            )
          ],
        ),
      ),
    );
  }

  // 🔧 INPUT
  Widget _input(TextEditingController c, String label) {
    return TextField(
      controller: c,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: const Color(0xFFF3F4F6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // 🔧 DROPDOWN
  Widget _dropdown() {
    return DropdownButtonFormField(
      value: gender,
      items: ["Male", "Female", "Other"]
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: (v) => setState(() => gender = v.toString()),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF3F4F6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void _error(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}