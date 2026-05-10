import 'package:flutter/material.dart';

class DistrictChart extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const DistrictChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: data.map((d) {
        return ListTile(
          title: Text(d['district']),
          subtitle: LinearProgressIndicator(
            value: (d['bookings'] as int) / 10,
          ),
          trailing: Text("₹${d['revenue'].toStringAsFixed(0)}"),
        );
      }).toList(),
    );
  }
}