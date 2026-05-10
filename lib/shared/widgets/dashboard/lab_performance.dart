import 'package:flutter/material.dart';

class LabPerformanceWidget extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const LabPerformanceWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: data.map((d) {
        return ListTile(
          leading: const Icon(Icons.science),
          title: Text(d['lab']),
          subtitle: Text("${d['bookings']} bookings"),
          trailing: Text("₹${d['revenue']}"),
        );
      }).toList(),
    );
  }
}