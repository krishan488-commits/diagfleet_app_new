import 'dart:convert';
import 'package:http/http.dart' as http;

class RouteService {

  /// 🔥 SINGLE ROUTE (Runner → 1 Stop)
  Future<Map<String, dynamic>> getRoute(
    double startLat,
    double startLng,
    double endLat,
    double endLng,
  ) async {
    final url = _buildSingleUrl(startLat, startLng, endLat, endLng);

    final res = await http.get(Uri.parse(url));

    if (res.statusCode != 200) {
      throw Exception("❌ Route fetch failed");
    }

    final data = jsonDecode(res.body);
    final route = data["routes"][0];

    return {
      "points": _decodeCoords(route["geometry"]["coordinates"]),
      "distanceKm": route["distance"] / 1000,
      "durationMin": route["duration"] / 60,
    };
  }

  /// 🔥 MULTI STOP ROUTE (AI ROUTE)
  Future<Map<String, dynamic>> getMultiStopRoute(
    double startLat,
    double startLng,
    List<Map<String, dynamic>> stops,
  ) async {
    final url = _buildMultiUrl(startLat, startLng, stops);

    final res = await http.get(Uri.parse(url));

    if (res.statusCode != 200) {
      throw Exception("❌ Multi-route failed");
    }

    final data = jsonDecode(res.body);
    final route = data["routes"][0];

    return {
      "points": _decodeCoords(route["geometry"]["coordinates"]),
      "distanceKm": route["distance"] / 1000,
      "durationMin": route["duration"] / 60,
    };
  }

  /// 🔥 BUILD SINGLE URL
  String _buildSingleUrl(
    double startLat,
    double startLng,
    double endLat,
    double endLng,
  ) {
    return "https://router.project-osrm.org/route/v1/driving/"
        "$startLng,$startLat;$endLng,$endLat"
        "?overview=full&geometries=geojson";
  }

  /// 🔥 BUILD MULTI STOP URL
  String _buildMultiUrl(
    double startLat,
    double startLng,
    List<Map<String, dynamic>> stops,
  ) {
    String coords = "$startLng,$startLat";

    for (var s in stops) {
      coords += ";${s['lng']},${s['lat']}";
    }

    return "https://router.project-osrm.org/route/v1/driving/"
        "$coords?overview=full&geometries=geojson";
  }

  /// 🔥 CONVERT GEOJSON → LATLNG
  List<Map<String, double>> _decodeCoords(List coords) {
    return coords.map<Map<String, double>>((c) {
      return {
        "lat": c[1].toDouble(),
        "lng": c[0].toDouble(),
      };
    }).toList();
  }
}