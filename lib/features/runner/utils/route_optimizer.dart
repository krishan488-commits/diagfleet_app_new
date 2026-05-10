import 'package:latlong2/latlong.dart';

class RouteOptimizer {

  List<Map<String, dynamic>> optimize(
      double startLat,
      double startLng,
      List<Map<String, dynamic>> stops,
      ) {

    List<Map<String, dynamic>> result = [];
    double currentLat = startLat;
    double currentLng = startLng;

    while (stops.isNotEmpty) {

      stops.sort((a, b) {
        final da = _score(a, currentLat, currentLng);
        final db = _score(b, currentLat, currentLng);
        return da.compareTo(db);
      });

      final next = stops.removeAt(0);
      result.add(next);

      currentLat = next['lat'];
      currentLng = next['lng'];
    }

    return result;
  }

  double _score(Map stop, double lat, double lng) {
    final dLat = stop['lat'] - lat;
    final dLng = stop['lng'] - lng;

    final distance = (dLat * dLat + dLng * dLng);

    /// 🔥 priority boost
    final priority = stop['priority'] ?? "Normal";

    double priorityWeight = 0;
    if (priority == "High") priorityWeight = -0.5;

    return distance + priorityWeight;
  }
}