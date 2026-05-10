// lib/services/user_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final _ref = FirebaseFirestore.instance.collection("users");

  Stream<QuerySnapshot> streamUsers() {
    return _ref.orderBy("createdAt", descending: true).snapshots();
  }

  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    await _ref.doc(uid).update(data);
  }

  Future<void> deleteUser(String uid) async {
    await _ref.doc(uid).delete();
  }

  Future<void> toggleActive(String uid, bool value) async {
    await _ref.doc(uid).update({"isActive": value});
  }
}