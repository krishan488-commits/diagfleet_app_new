import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/route_service.dart';

class MapScreen extends StatefulWidget {
  final String runnerId; // 🔥 runner live tracking
  final List<Map<String, dynamic>> stops; // 🔥 ordered stops (AI output)

  const MapScreen({
    super.key,
    required this.runnerId,
    required this.stops,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  List<LatLng> routePoints = [];
  int currentStopIndex = 0;
  double distanceKm = 0;
  double etaMin = 0;

  @override
  void initState() {
    super.initState();
    loadRoute();
  }

  /// 🔥 LOAD MULTI-STOP ROUTE
  Future<void> loadRoute() async {
    try {
      // temporary start (runner live से override होगा)
      double startLat = widget.stops.first['lat'];
      double startLng = widget.stops.first['lng'];

      final data = await RouteService().getMultiStopRoute(
        startLat,
        startLng,
        widget.stops,
      );

      setState(() {
        routePoints = (data['points'] as List)
            .map<LatLng>((p) => LatLng(p['lat'], p['lng']))
            .toList();

        distanceKm = data['distanceKm'];
        etaMin = data['durationMin'];
      });
    } catch (e) {
      debugPrint("Route error: $e");
    }
  }

  /// 🔥 FIND NEAREST STOP (next stop highlight)
  int findNearestStop(double lat, double lng) {
    double minDist = 999999;
    int index = 0;

    for (int i = 0; i < widget.stops.length; i++) {
      final s = widget.stops[i];
      final d = _dist(lat, lng, s['lat'], s['lng']);

      if (d < minDist) {
        minDist = d;
        index = i;
      }
    }
    return index;
  }

  double _dist(aLat, aLng, bLat, bLng) {
    final dLat = aLat - bLat;
    final dLng = aLng - bLng;
    return (dLat * dLat + dLng * dLng);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live Runner Tracking")),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('runners')
            .doc(widget.runnerId)
            .snapshots(),
        builder: (context, snap) {

          if (!snap.hasData || snap.data!.data() == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snap.data!.data() as Map<String, dynamic>;
          final runnerLat = (data['lat'] ?? 0).toDouble();
          final runnerLng = (data['lng'] ?? 0).toDouble();

          /// 🔥 update current stop
          currentStopIndex = findNearestStop(runnerLat, runnerLng);

          return Stack(
            children: [

              /// 🌍 MAP
              FlutterMap(
                options: MapOptions(
                  initialCenter: LatLng(runnerLat, runnerLng),
                  initialZoom: 14,
                ),
                children: [

                  /// 🗺️ TILE
                  TileLayer(
                    urlTemplate:
                        "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    userAgentPackageName: 'diagfleet.app',
                  ),

                  /// 🔵 ROUTE LINE
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        strokeWidth: 4,
                        color: Colors.blue,
                      ),
                    ],
                  ),

                  /// 📍 MARKERS
                  MarkerLayer(
                    markers: [

                      /// 🟢 RUNNER (LIVE)
                      Marker(
                        point: LatLng(runnerLat, runnerLng),
                        width: 40,
                        height: 40,
                        child: const Icon(Icons.delivery_dining,
                            color: Colors.green, size: 35),
                      ),

                      /// 🔴 STOPS
                      ...widget.stops.asMap().entries.map((entry) {
                        int i = entry.key;
                        var s = entry.value;

                        final isCurrent = i == currentStopIndex;

                        return Marker(
                          point: LatLng(s['lat'], s['lng']),
                          width: 40,
                          height: 40,
                          child: Icon(
                            Icons.location_pin,
                            size: isCurrent ? 45 : 35,
                            color: isCurrent ? Colors.orange : Colors.red,
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),

              /// 🔥 INFO PANEL
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 6)
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Distance: ${distanceKm.toStringAsFixed(2)} km"),
                      Text("ETA: ${etaMin.toStringAsFixed(0)} min"),
                      Text("Next Stop: #${currentStopIndex + 1}"),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}