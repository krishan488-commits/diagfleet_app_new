import 'package:cloud_firestore/cloud_firestore.dart';

class BatchService {
  final _db = FirebaseFirestore.instance;

  Future<List<QueryDocumentSnapshot>> getNearbyBookings(
      double runnerLat,
      double runnerLng,
      ) async {

    final snap = await _db
        .collection('bookings')
        .where('pickupStatus', isEqualTo: 'Ready')
        .limit(20)
        .get();

    final docs = snap.docs;

    docs.sort((a, b) {
      final da = _dist(a, runnerLat, runnerLng);
      final db = _dist(b, runnerLat, runnerLng);
      return da.compareTo(db);
    });

    /// 🔥 top 5 nearest = batch
    return docs.take(5).toList();
  }

  double _dist(QueryDocumentSnapshot d, double lat, double lng) {
    final data = d.data() as Map<String, dynamic>;
    final dLat = (data['lat'] ?? 0) - lat;
    final dLng = (data['lng'] ?? 0) - lng;
    return (dLat * dLat + dLng * dLng);
  }
}