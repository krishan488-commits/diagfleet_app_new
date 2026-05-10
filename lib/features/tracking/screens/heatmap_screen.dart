import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class HeatmapScreen extends StatelessWidget {
  final List<Map<String, dynamic>> points;

  const HeatmapScreen({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Heatmap")),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(28.6, 77.2),
          initialZoom: 10,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
          ),
          CircleLayer(
            circles: points.map((p) {
              return CircleMarker(
                point: LatLng(p['lat'], p['lng']),
                radius: 10,
                color: Colors.red.withOpacity(0.4),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}