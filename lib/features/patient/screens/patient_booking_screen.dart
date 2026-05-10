import 'package:flutter/material.dart';

class PatientBookingScreen extends StatelessWidget {
  const PatientBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Booking")),
      body: const Center(child: Text("Booking Screen")),
    );
  }
}