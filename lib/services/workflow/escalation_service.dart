import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/config/sla_config.dart';
import '../assign/auto_assign_service.dart';

class EscalationService {
  final _db = FirebaseFirestore.instance;

  /// 🔥 MASTER RUN
  Future<void> runEngine() async {
    final snap = await _db.collection('bookings').get();

    for (var doc in snap.docs) {
      final data = doc.data();

      final created = (data['createdAt'] as Timestamp?)?.toDate();
      if (created == null) continue;

      final now = DateTime.now();
      final hours = now.difference(created).inHours;

      /// 1️⃣ NOT ASSIGNED → ESCALATE
      if (data['phleboId'] == null && hours > SLAConfig.assignSla) {
        await _escalate(doc.id, "NOT_ASSIGNED");
        await AutoAssignService().autoAssign(doc.id);
      }

      /// 2️⃣ NOT COLLECTED
      if (data['status'] == "Assigned" &&
          hours > SLAConfig.collectSla) {

        await _penalize(
          userId: data['phleboId'],
          amount: SLAConfig.phleboPenalty,
        );

        await _escalate(doc.id, "COLLECTION_DELAY");

        /// 🔥 REASSIGN PHLEBO
        await _reassignPhlebo(doc.id);
      }

      /// 3️⃣ NOT PICKED
      if (data['status'] == "Sample Collected" &&
          hours > SLAConfig.pickupSla) {

        await _penalize(
          userId: data['runnerId'],
          amount: SLAConfig.runnerPenalty,
        );

        await _escalate(doc.id, "PICKUP_DELAY");

        /// 🔥 REASSIGN RUNNER
        await _reassignRunner(doc.id);
      }
    }
  }

  /// 🔥 ESCALATION LOG
  Future<void> _escalate(String bookingId, String type) async {
    await _db.collection('alerts').add({
      "bookingId": bookingId,
      "type": type,
      "message": "SLA Breach: $type",
      "createdAt": FieldValue.serverTimestamp(),
      "status": "open",
    });
  }

  /// 🔥 PENALTY SYSTEM
  Future<void> _penalize({
    required String? userId,
    required int amount,
  }) async {
    if (userId == null) return;

    await _db.collection('penalties').add({
      "userId": userId,
      "amount": amount,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  /// 🔥 REASSIGN PHLEBO
  Future<void> _reassignPhlebo(String bookingId) async {
    await _db.collection('bookings').doc(bookingId).update({
      "phleboId": null,
      "phleboName": null,
      "status": "Booked",
    });

    await AutoAssignService().autoAssign(bookingId);
  }

  /// 🔥 REASSIGN RUNNER
  Future<void> _reassignRunner(String bookingId) async {
    await _db.collection('bookings').doc(bookingId).update({
      "runnerId": null,
      "runnerName": null,
      "pickupStatus": "Pending",
    });
  }
}