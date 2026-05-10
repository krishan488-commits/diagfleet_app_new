import 'package:cloud_firestore/cloud_firestore.dart';

class EarningsService {
  final _db = FirebaseFirestore.instance;

  /// 🔥 TOTAL EARNINGS
  Future<double> getTotalEarnings(String userId) async {
    final snap = await _db
        .collection('bookings')
        .where('phleboId', isEqualTo: userId)
        .get();

    double total = 0;

    for (var d in snap.docs) {
      final data = d.data();
      total += (data['commission'] ?? 0).toDouble();
    }

    return total;
  }

  /// 🔥 TOTAL PENALTY
  Future<double> getTotalPenalty(String userId) async {
    final snap = await _db
        .collection('penalties')
        .where('userId', isEqualTo: userId)
        .get();

    double total = 0;

    for (var d in snap.docs) {
      final data = d.data();
      total += (data['amount'] ?? 0).toDouble();
    }

    return total;
  }

  /// 🔥 NET
  Future<Map<String, double>> getNetEarnings(String userId) async {
    final earnings = await getTotalEarnings(userId);
    final penalty = await getTotalPenalty(userId);

    return {
      "earnings": earnings,
      "penalty": penalty,
      "net": earnings - penalty,
    };
  }
}