import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class RunnerLocationService {
  final _db = FirebaseFirestore.instance;

  Future<void> startTracking(String runnerId) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) return;

    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 20, // 🔥 every 20 meters
      ),
    ).listen((Position pos) async {
      await _db.collection('runners').doc(runnerId).update({
        "lat": pos.latitude,
        "lng": pos.longitude,
        "lastLocationAt": FieldValue.serverTimestamp(),
      });
    });
  }
}