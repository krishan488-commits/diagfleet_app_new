import 'package:cloud_firestore/cloud_firestore.dart';

class WalletService {
  final _db = FirebaseFirestore.instance;

  /// 🔥 CREDIT (earning)
  Future<void> credit({
    required String userId,
    required double amount,
    required String refId,
  }) async {
    final walletRef = _db.collection('wallets').doc(userId);

    await _db.runTransaction((txn) async {
      final snap = await txn.get(walletRef);

      double current = 0;

      if (snap.exists) {
        current = (snap['balance'] ?? 0).toDouble();
      }

      txn.set(walletRef, {
        "userId": userId,
        "balance": current + amount,
        "totalEarnings": FieldValue.increment(amount),
        "updatedAt": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      /// 🔥 TRANSACTION LOG
      txn.set(_db.collection('transactions').doc(), {
        "userId": userId,
        "type": "credit",
        "amount": amount,
        "source": "BOOKING",
        "referenceId": refId,
        "createdAt": FieldValue.serverTimestamp(),
      });
    });
  }

  /// 🔥 DEBIT (penalty auto deduction)
  Future<void> debit({
    required String userId,
    required double amount,
    required String refId,
  }) async {
    final walletRef = _db.collection('wallets').doc(userId);

    await _db.runTransaction((txn) async {
      final snap = await txn.get(walletRef);

      double current = 0;

      if (snap.exists) {
        current = (snap['balance'] ?? 0).toDouble();
      }

      txn.update(walletRef, {
        "balance": current - amount,
        "totalPenalty": FieldValue.increment(amount),
        "updatedAt": FieldValue.serverTimestamp(),
      });

      /// 🔥 TRANSACTION LOG
      txn.set(_db.collection('transactions').doc(), {
        "userId": userId,
        "type": "debit",
        "amount": amount,
        "source": "PENALTY",
        "referenceId": refId,
        "createdAt": FieldValue.serverTimestamp(),
      });
    });
  }
}