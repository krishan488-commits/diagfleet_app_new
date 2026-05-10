import 'package:cloud_firestore/cloud_firestore.dart';

class BookingService {
  final _db = FirebaseFirestore.instance;

  Future<String> createBooking(Map<String, dynamic> data) async {
    final doc = _db.collection('bookings').doc();

    await doc.set({
      ...data,
      "bookingId": doc.id,
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    });

    return doc.id; // 🔥 return bookingId
  }
}