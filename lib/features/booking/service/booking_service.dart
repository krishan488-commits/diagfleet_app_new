import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/booking_model.dart';

class BookingService {

  ////////////////////////////////////////////////////////////
  /// FIRESTORE

  final _db =
      FirebaseFirestore.instance;

  ////////////////////////////////////////////////////////////
  /// COLLECTIONS

  final _bookingRef =
      FirebaseFirestore.instance
          .collection("bookings");

  final _activityRef =
      FirebaseFirestore.instance
          .collection(
        "booking_activity",
      );

  final _notesRef =
      FirebaseFirestore.instance
          .collection(
        "booking_notes",
      );

  ////////////////////////////////////////////////////////////
  /// CREATE BOOKING

  Future<void> createBooking(
    BookingModel booking,
  ) async {

    final doc =
        _bookingRef.doc();

    final bookingId =

        "BK-${DateTime.now().millisecondsSinceEpoch}";

    final newBooking =
        booking.copyWith(

      id: doc.id,

      bookingId: bookingId,

      createdAt:
          DateTime.now(),
    );

    //////////////////////////////////////////////////////////
    /// SAVE

    await doc.set(
      newBooking.toMap(),
    );

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: doc.id,

      title:
          "Booking Created",

      description:
          "New booking created successfully",

      createdBy:
          booking.createdBy,
    );
  }

  ////////////////////////////////////////////////////////////
  /// UPDATE BOOKING

  Future<void> updateBooking(
    String docId,
    Map<String, dynamic> data,
  ) async {

    await _bookingRef
        .doc(docId)
        .update({

      ...data,

      "updatedAt":
          FieldValue.serverTimestamp(),
    });

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: docId,

      title:
          "Booking Updated",

      description:
          "Booking details updated",

      createdBy: "ADMIN",
    );
  }

  ////////////////////////////////////////////////////////////
  /// DELETE BOOKING

  Future<void> deleteBooking(
    String docId,
  ) async {

    await _bookingRef
        .doc(docId)
        .delete();

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: docId,

      title:
          "Booking Deleted",

      description:
          "Booking deleted from system",

      createdBy: "ADMIN",
    );
  }

  ////////////////////////////////////////////////////////////
  /// GET SINGLE BOOKING

  Future<BookingModel?> getBooking(
    String docId,
  ) async {

    final doc =
        await _bookingRef
            .doc(docId)
            .get();

    if (!doc.exists) {
      return null;
    }

    return BookingModel.fromMap(

      doc.data()!,

      doc.id,
    );
  }

  ////////////////////////////////////////////////////////////
  /// STREAM BOOKINGS

  Stream<List<BookingModel>>
      streamBookings({

    String? search,

    String? status,

    String? village,

    String? phleboId,

    String? runnerId,
  }) {

    Query query =
        _bookingRef.orderBy(

      "createdAt",

      descending: true,
    );

    //////////////////////////////////////////////////////////
    /// STATUS

    if (status != null &&
        status.isNotEmpty) {

      query = query.where(

        "status",

        isEqualTo: status,
      );
    }

    //////////////////////////////////////////////////////////
    /// VILLAGE

    if (village != null &&
        village.isNotEmpty) {

      query = query.where(

        "village",

        isEqualTo: village,
      );
    }

    //////////////////////////////////////////////////////////
    /// PHLEBO

    if (phleboId != null &&
        phleboId.isNotEmpty) {

      query = query.where(

        "phleboId",

        isEqualTo: phleboId,
      );
    }

    //////////////////////////////////////////////////////////
    /// RUNNER

    if (runnerId != null &&
        runnerId.isNotEmpty) {

      query = query.where(

        "runnerId",

        isEqualTo: runnerId,
      );
    }

    //////////////////////////////////////////////////////////
    /// STREAM

    return query.snapshots().map(

      (snapshot) {

        var list =
            snapshot.docs.map(

          (doc) {

            return BookingModel
                .fromMap(

              doc.data()
                  as Map<String,
                      dynamic>,

              doc.id,
            );
          },
        ).toList();

        //////////////////////////////////////////////////////
        /// SEARCH

        if (search != null &&
            search.isNotEmpty) {

          list = list.where((b) {

            final s =
                search.toLowerCase();

            return

                b.patientName
                    .toLowerCase()
                    .contains(s)

                ||

                b.mobile
                    .toLowerCase()
                    .contains(s)

                ||

                b.bookingId
                    .toLowerCase()
                    .contains(s)

                ||

                b.village
                    .toLowerCase()
                    .contains(s);

          }).toList();
        }

        return list;
      },
    );
  }

  ////////////////////////////////////////////////////////////
  /// ASSIGN PHLEBO

  Future<void> assignPhlebo({

    required String bookingId,

    required String phleboId,

    required String phleboName,
  }) async {

    await _bookingRef
        .doc(bookingId)
        .update({

      "phleboId":
          phleboId,

      "phleboName":
          phleboName,

      "status":
          BookingStatus
              .phleboAssigned
              .name,

      "updatedAt":
          FieldValue.serverTimestamp(),
    });

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: bookingId,

      title:
          "Phlebo Assigned",

      description:
          "$phleboName assigned",

      createdBy: "ADMIN",
    );
  }

  ////////////////////////////////////////////////////////////
  /// ASSIGN RUNNER

  Future<void> assignRunner({

    required String bookingId,

    required String runnerId,

    required String runnerName,
  }) async {

    await _bookingRef
        .doc(bookingId)
        .update({

      "runnerId":
          runnerId,

      "runnerName":
          runnerName,

      "updatedAt":
          FieldValue.serverTimestamp(),
    });

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: bookingId,

      title:
          "Runner Assigned",

      description:
          "$runnerName assigned",

      createdBy: "ADMIN",
    );
  }

  ////////////////////////////////////////////////////////////
  /// UPDATE STATUS

  Future<void> updateStatus({

    required String bookingId,

    required BookingStatus status,
  }) async {

    final data = {

      "status":
          status.name,

      "updatedAt":
          FieldValue.serverTimestamp(),
    };

    //////////////////////////////////////////////////////////
    /// AUTO TIMESTAMPS

    if (status ==

        BookingStatus
            .sampleCollected) {

      data["sampleCollectedAt"] =
          FieldValue.serverTimestamp();
    }

    if (status ==

        BookingStatus
            .completed) {

      data["completedAt"] =
          FieldValue.serverTimestamp();
    }

    //////////////////////////////////////////////////////////
    /// UPDATE

    await _bookingRef
        .doc(bookingId)
        .update(data);

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: bookingId,

      title:
          "Status Updated",

      description:
          "Status changed to ${status.name}",

      createdBy: "ADMIN",
    );
  }

  ////////////////////////////////////////////////////////////
  /// PAYMENT COLLECTION

  Future<void> collectPayment({

    required String bookingId,

    required double paidAmount,

    required String method,
  }) async {

    await _bookingRef
        .doc(bookingId)
        .update({

      "paidAmount":
          paidAmount,

      "paymentMethod":
          method,

      "paymentStatus":
          "paid",

      "paidAt":
          FieldValue.serverTimestamp(),
    });

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: bookingId,

      title:
          "Payment Collected",

      description:
          "₹$paidAmount collected via $method",

      createdBy: "ADMIN",
    );
  }

  ////////////////////////////////////////////////////////////
  /// REPORT UPLOAD

  Future<void>
      markReportUploaded({

    required String bookingId,

    required String reportUrl,
  }) async {

    await _bookingRef
        .doc(bookingId)
        .update({

      "reportUploaded":
          true,

      "reportUrl":
          reportUrl,

      "reportUploadedAt":
          FieldValue.serverTimestamp(),
    });

    //////////////////////////////////////////////////////////
    /// ACTIVITY

    await addActivity(

      bookingId: bookingId,

      title:
          "Report Uploaded",

      description:
          "Lab report uploaded successfully",

      createdBy: "LAB",
    );
  }

  ////////////////////////////////////////////////////////////
  /// ADD NOTE

  Future<void> addNote({

    required String bookingId,

    required String note,

    required String createdBy,
  }) async {

    await _notesRef.add({

      "bookingId":
          bookingId,

      "note": note,

      "createdBy":
          createdBy,

      "createdAt":
          FieldValue.serverTimestamp(),
    });
  }

  ////////////////////////////////////////////////////////////
  /// NOTES STREAM

  Stream<QuerySnapshot>
      streamNotes(
    String bookingId,
  ) {

    return _notesRef

        .where(

          "bookingId",

          isEqualTo: bookingId,
        )

        .orderBy(

          "createdAt",

          descending: true,
        )

        .snapshots();
  }

  ////////////////////////////////////////////////////////////
  /// ADD ACTIVITY

  Future<void> addActivity({

    required String bookingId,

    required String title,

    required String description,

    required String createdBy,
  }) async {

    await _activityRef.add({

      "bookingId":
          bookingId,

      "title":
          title,

      "description":
          description,

      "createdBy":
          createdBy,

      "createdAt":
          FieldValue.serverTimestamp(),
    });
  }

  ////////////////////////////////////////////////////////////
  /// ACTIVITY STREAM

  Stream<QuerySnapshot>
      streamActivity(
    String bookingId,
  ) {

    return _activityRef

        .where(

          "bookingId",

          isEqualTo: bookingId,
        )

        .orderBy(

          "createdAt",

          descending: true,
        )

        .snapshots();
  }

  ////////////////////////////////////////////////////////////
  /// KPI TOTAL

  Future<int>
      getTotalBookings() async {

    final snap =
        await _bookingRef.get();

    return snap.docs.length;
  }

  ////////////////////////////////////////////////////////////
  /// KPI REVENUE

  Future<double>
      getTotalRevenue() async {

    final snap =
        await _bookingRef.get();

    double total = 0;

    for (final doc
        in snap.docs) {

      final data = doc.data();

      total +=
          (data['amount'] ?? 0)
              .toDouble();
    }

    return total;
  }

  ////////////////////////////////////////////////////////////
  /// KPI PENDING

  Future<int>
      getPendingBookings()
          async {

    final snap =
        await _bookingRef

            .where(

              "status",

              isEqualTo:
                  BookingStatus
                      .pending
                      .name,
            )

            .get();

    return snap.docs.length;
  }

  ////////////////////////////////////////////////////////////
  /// KPI COMPLETED

  Future<int>
      getCompletedBookings()
          async {

    final snap =
        await _bookingRef

            .where(

              "status",

              isEqualTo:
                  BookingStatus
                      .completed
                      .name,
            )

            .get();

    return snap.docs.length;
  }

  ////////////////////////////////////////////////////////////
  /// KPI TODAY

  Future<int>
      getTodayBookings()
          async {

    final now =
        DateTime.now();

    final start =
        DateTime(

      now.year,

      now.month,

      now.day,
    );

    final snap =
        await _bookingRef

            .where(

              "createdAt",

              isGreaterThanOrEqualTo:
                  Timestamp.fromDate(
                start,
              ),
            )

            .get();

    return snap.docs.length;
  }

  ////////////////////////////////////////////////////////////
  /// BULK DELETE

  Future<void> bulkDelete(
    List<String> ids,
  ) async {

    final batch =
        _db.batch();

    for (final id in ids) {

      batch.delete(
        _bookingRef.doc(id),
      );
    }

    await batch.commit();
  }
}