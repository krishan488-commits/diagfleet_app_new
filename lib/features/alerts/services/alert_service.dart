import 'package:cloud_firestore/cloud_firestore.dart';

class AlertService {
  final _db = FirebaseFirestore.instance;

  /// 🔥 1) DELAY DETECTION (SLA आधारित)
  Future<void> detectDelayedBookings() async {
    final now = DateTime.now();

    final snap = await _db.collection('bookings')
        .where('status', isEqualTo: 'Booked')
        .get();

    for (var doc in snap.docs) {
      final data = doc.data();

      final created =
          (data['createdAt'] as Timestamp?)?.toDate();

      if (created == null) continue;

      final diff = now.difference(created).inHours;

      /// 🔥 SLA: 4 घंटे से ज्यादा delay
      if (diff > 4) {
        await _createAlert(
          type: "DELAY",
          message: "Booking delayed >4 hrs",
          bookingId: doc.id,
        );
      }
    }
  }

  /// 🔥 2) LOW PERFORMANCE LAB DETECT
  Future<void> detectLowPerformanceLabs() async {
    final snap = await _db.collection('bookings').get();

    Map<String, int> labCount = {};

    for (var d in snap.docs) {
      final data = d.data();
      final lab = data['labName'] ?? "Unknown";

      labCount[lab] = (labCount[lab] ?? 0) + 1;
    }

    for (var entry in labCount.entries) {
      if (entry.value < 5) {
        await _createAlert(
          type: "LAB_LOW",
          message: "Low performance lab: ${entry.key}",
        );
      }
    }
  }

  /// 🔥 3) ALERT CREATE
  Future<void> _createAlert({
    required String type,
    required String message,
    String? bookingId,
  }) async {
    await _db.collection('alerts').add({
      "type": type,
      "message": message,
      "bookingId": bookingId,
      "createdAt": FieldValue.serverTimestamp(),
      "status": "open",
    });
  }
}