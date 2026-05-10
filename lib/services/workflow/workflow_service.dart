import 'package:cloud_firestore/cloud_firestore.dart';

class WorkflowService {
  final _db = FirebaseFirestore.instance;

  /// 🔥 LEAD → BOOKING
  Future<String> convertLeadToBooking({
    required String leadId,
    required Map<String, dynamic> leadData,
  }) async {
    final bookingRef = _db.collection('bookings').doc();

    final bookingData = {
      "bookingId": bookingRef.id,
      "leadId": leadId,

      // 👤 patient
      "fullName": leadData['fullName'],
      "mobile": leadData['mobile'],
      "title": leadData['title'],

      // 📍 location
      "lat": leadData['lat'],
      "lng": leadData['lng'],
      "district": leadData['district'],
      "state": leadData['state'],
      "pincode": leadData['pincode'],
      "village": leadData['village'],

      // 🧪 tests
      "tests": leadData['interestedTests'] ?? [],

      // 💰 billing
      "totalAmount": leadData['estimatedAmount'] ?? 0,
      "paymentStatus": "Pending",
      "paymentMode": "Cash",

      // 📊 status
      "status": "Booked",
      "createdAt": FieldValue.serverTimestamp(),
      "createdBy": "SYSTEM",
    };

    final batch = _db.batch();

    /// create booking
    batch.set(bookingRef, bookingData);

    /// update lead
    batch.update(_db.collection('leads').doc(leadId), {
      "status": "Converted",
      "convertedBookingId": bookingRef.id,
      "updatedAt": FieldValue.serverTimestamp(),
    });

    await batch.commit();

    return bookingRef.id;
  }

  /// 🔄 TRACK STATUS UPDATE
  Future<void> updateBookingStatus({
    required String bookingId,
    required String status,
    String? updatedBy,
  }) async {
    await _db.collection('bookings').doc(bookingId).update({
      "status": status,
      "updatedAt": FieldValue.serverTimestamp(),
    });

    /// 🧾 status history log
    await _db.collection('booking_status_logs').add({
      "bookingId": bookingId,
      "status": status,
      "updatedBy": updatedBy ?? "SYSTEM",
      "time": FieldValue.serverTimestamp(),
    });
  }

  /// 📦 HANDOVER TRACKING (PHLEBO → RUNNER → LAB)
  Future<void> createHandover({
    required String bookingId,
    required String fromId,
    required String fromName,
    required String fromType,
    required String toId,
    required String toName,
    required String toType,
    String sampleType = "Blood",
    String? remarks,
  }) async {
    await _db.collection('handover').add({
      "bookingId": bookingId,

      "fromId": fromId,
      "fromName": fromName,
      "fromType": fromType,

      "toId": toId,
      "toName": toName,
      "toType": toType,

      "sampleType": sampleType,
      "remarks": remarks ?? "",

      "status": "In Transit",
      "handoverAt": FieldValue.serverTimestamp(),
    });
  }
}