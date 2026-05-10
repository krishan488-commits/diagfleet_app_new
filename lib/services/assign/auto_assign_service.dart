import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math' as math;

class AutoAssignService {
  final _db = FirebaseFirestore.instance;

  /// 🔥 MAIN AUTO ASSIGN
  Future<void> autoAssign(String bookingId) async {
    try {
      final bookingRef = _db.collection('bookings').doc(bookingId);
      final bookingSnap = await bookingRef.get();

      if (!bookingSnap.exists) return;

      final b = bookingSnap.data() as Map<String, dynamic>;

      /// ❌ already assigned
      if (b['phleboId'] != null) return;

      final bookingLat = b['lat'];
      final bookingLng = b['lng'];
      final priority = b['priority'] ?? "Normal";

      /// 🔥 GET ACTIVE PHLEBOS
      final phSnap = await _db
          .collection('phlebos')
          .where('isActive', isEqualTo: true)
          .get();

      if (phSnap.docs.isEmpty) return;

      /// 🔥 SCORING ENGINE
      final scored = phSnap.docs.map((doc) {
        final p = doc.data();

        final load = (p['currentLoad'] ?? 0) as int;

        double distance = 9999;

        if (bookingLat != null &&
            bookingLng != null &&
            p['lat'] != null &&
            p['lng'] != null) {
          distance = _calculateDistance(
            bookingLat,
            bookingLng,
            p['lat'],
            p['lng'],
          );
        }

        /// 🔥 FINAL SCORE (distance + load weight)
        final score = distance + (load * 2);

        return {
          "doc": doc,
          "score": score,
          "distance": distance,
          "load": load,
        };
      }).toList();

      /// 🔥 SORT (BEST FIRST)
      scored.sort((a, b) =>
          (a['score'] as double).compareTo(b['score'] as double));

      final best = scored.first;
      final bestDoc = best['doc'] as QueryDocumentSnapshot;
      final bestData = bestDoc.data() as Map<String, dynamic>;

      /// 🔥 ASSIGN BOOKING
      await bookingRef.update({
        "phleboId": bestDoc.id,
        "phleboName": bestData['name'] ?? "",

        "assignmentType": "Auto",
        "status": "Assigned",
        "assignedAt": FieldValue.serverTimestamp(),

        "assignmentMeta": {
          "distance": best['distance'],
          "load": best['load'],
          "priority": priority,
        },

        "updatedAt": FieldValue.serverTimestamp(),
      });

      /// 🔥 UPDATE LOAD
      await bestDoc.reference.update({
        "currentLoad": FieldValue.increment(1),
      });

      /// 🔥 LOG
      await _db.collection('assignment_logs').add({
        "bookingId": bookingId,
        "phleboId": bestDoc.id,
        "type": "AUTO",
        "distance": best['distance'],
        "load": best['load'],
        "createdAt": FieldValue.serverTimestamp(),
      });

    } catch (e) {
      print("❌ AutoAssign Error: $e");
    }
  }

  /// 🔥 FIX FOR YOUR ERROR (alias method)
  Future<void> autoAssignBooking(String bookingId) async {
    return autoAssign(bookingId);
  }

  /// 🔥 REAL DISTANCE CALCULATION (HAVERSINE)
  double _calculateDistance(
      double lat1, double lng1, double lat2, double lng2) {

    const double R = 6371;

    final dLat = _degToRad(lat2 - lat1);
    final dLng = _degToRad(lng2 - lng1);

    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degToRad(lat1)) *
            math.cos(_degToRad(lat2)) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);

    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

    return R * c;
  }

  double _degToRad(double deg) => deg * (math.pi / 180);
}