import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LeadToBookingScreen extends StatefulWidget {
  final Map<String, dynamic> lead;

  const LeadToBookingScreen({super.key, required this.lead});

  @override
  State<LeadToBookingScreen> createState() => _LeadToBookingScreenState();
}

class _LeadToBookingScreenState extends State<LeadToBookingScreen> {

  late TextEditingController nameController;
  late TextEditingController mobileController;
  late TextEditingController villageController;

  List selectedTests = [];
  String selectedServiceType = "Home Collection";

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(text: widget.lead["fullName"]);
    mobileController =
        TextEditingController(text: widget.lead["mobile"]);
    villageController =
        TextEditingController(text: widget.lead["village"]);

    selectedTests = widget.lead["interestedTests"] ?? [];
  }

  // 🔥 CREATE BOOKING
  Future<void> createBooking() async {
    final bookingId =
        "BOOK-${DateTime.now().millisecondsSinceEpoch}";

    await FirebaseFirestore.instance
        .collection("bookings")
        .doc(bookingId)
        .set({
      "bookingId": bookingId,

      "leadId": widget.lead["leadId"],

      "fullName": nameController.text,
      "mobile": mobileController.text,

      "state": widget.lead["state"],
      "district": widget.lead["district"],
      "block": widget.lead["block"],
      "village": villageController.text,

      "lat": widget.lead["lat"],
      "lng": widget.lead["lng"],
      "location": widget.lead["location"],

      "tests": selectedTests,
      "serviceType": selectedServiceType,

      "status": "Booked",

      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    });

    // 🔥 UPDATE LEAD
    await FirebaseFirestore.instance
        .collection("leads")
        .doc(widget.lead["leadId"])
        .update({
      "status": "Converted",
      "convertedBookingId": bookingId,
      "updatedAt": FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Booking Created Successfully")),
    );

    Navigator.pop(context);
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Convert Lead → Booking")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Patient Name"),
            ),

            TextField(
              controller: mobileController,
              decoration: InputDecoration(labelText: "Mobile"),
            ),

            TextField(
              controller: villageController,
              decoration: InputDecoration(labelText: "Village"),
            ),

            SizedBox(height: 20),

            // TEST LIST
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Selected Tests",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            Wrap(
              children: selectedTests.map((test) {
                return Chip(label: Text(test));
              }).toList(),
            ),

            SizedBox(height: 20),

            // SERVICE TYPE
            DropdownButton<String>(
              value: selectedServiceType,
              items: [
                "Home Collection",
                "Visit Service Point"
              ].map((e) {
                return DropdownMenuItem(
                  value: e,
                  child: Text(e),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  selectedServiceType = val!;
                });
              },
            ),

            Spacer(),

            // 🔥 CREATE BUTTON
            ElevatedButton(
              onPressed: createBooking,
              child: Text("Create Booking"),
            )
          ],
        ),
      ),
    );
  }
}