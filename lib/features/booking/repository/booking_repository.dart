import '../datasource/firebase_booking_source.dart';

import '../models/booking_model.dart';

class BookingRepository {

  ////////////////////////////////////////////////////////////
  /// DATASOURCE

  final FirebaseBookingSource
      _source =
          FirebaseBookingSource();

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

    return _source.streamBookings(

      search: search,

      status: status,

      village: village,

      phleboId: phleboId,

      runnerId: runnerId,
    );
  }

  ////////////////////////////////////////////////////////////
  /// SINGLE BOOKING

  Future<BookingModel?>
      getBooking(
    String bookingId,
  ) {

    return _source.getBooking(
      bookingId,
    );
  }

  ////////////////////////////////////////////////////////////
  /// CREATE

  Future<void> createBooking(
    BookingModel booking,
  ) {

    return _source.createBooking(
      booking,
    );
  }

  ////////////////////////////////////////////////////////////
  /// UPDATE

  Future<void> updateBooking({

    required String bookingId,

    required Map<String, dynamic>
        data,
  }) {

    return _source.updateBooking(

      bookingId: bookingId,

      data: data,
    );
  }

  ////////////////////////////////////////////////////////////
  /// DELETE

  Future<void> deleteBooking(
    String bookingId,
  ) {

    return _source.deleteBooking(
      bookingId,
    );
  }

  ////////////////////////////////////////////////////////////
  /// BULK DELETE

  Future<void> bulkDelete(
    List<String> ids,
  ) {

    return _source.bulkDelete(
      ids,
    );
  }

  ////////////////////////////////////////////////////////////
  /// ASSIGN PHLEBO

  Future<void> assignPhlebo({

    required String bookingId,

    required String phleboId,

    required String phleboName,
  }) {

    return _source.assignPhlebo(

      bookingId: bookingId,

      phleboId: phleboId,

      phleboName: phleboName,
    );
  }

  ////////////////////////////////////////////////////////////
  /// ASSIGN RUNNER

  Future<void> assignRunner({

    required String bookingId,

    required String runnerId,

    required String runnerName,
  }) {

    return _source.assignRunner(

      bookingId: bookingId,

      runnerId: runnerId,

      runnerName: runnerName,
    );
  }

  ////////////////////////////////////////////////////////////
  /// UPDATE STATUS

  Future<void> updateStatus({

    required String bookingId,

    required BookingStatus status,
  }) {

    return _source.updateStatus(

      bookingId: bookingId,

      status: status,
    );
  }

  ////////////////////////////////////////////////////////////
  /// PAYMENT

  Future<void> collectPayment({

    required String bookingId,

    required double paidAmount,

    required String method,
  }) {

    return _source.collectPayment(

      bookingId: bookingId,

      paidAmount: paidAmount,

      method: method,
    );
  }

  ////////////////////////////////////////////////////////////
  /// REPORT

  Future<void>
      markReportUploaded({

    required String bookingId,

    required String reportUrl,
  }) {

    return _source.markReportUploaded(

      bookingId: bookingId,

      reportUrl: reportUrl,
    );
  }

  ////////////////////////////////////////////////////////////
  /// NOTES

  Future<void> addNote({

    required String bookingId,

    required String note,

    required String createdBy,
  }) {

    return _source.addNote(

      bookingId: bookingId,

      note: note,

      createdBy: createdBy,
    );
  }

  ////////////////////////////////////////////////////////////
  /// STREAM NOTES

  streamNotes(
    String bookingId,
  ) {

    return _source.streamNotes(
      bookingId,
    );
  }

  ////////////////////////////////////////////////////////////
  /// STREAM ACTIVITY

  streamActivity(
    String bookingId,
  ) {

    return _source.streamActivity(
      bookingId,
    );
  }

  ////////////////////////////////////////////////////////////
  /// KPI

  Future<int>
      getTotalBookings() {

    return _source
        .getTotalBookings();
  }

  Future<int>
      getTodayBookings() {

    return _source
        .getTodayBookings();
  }

  Future<int>
      getPendingBookings() {

    return _source
        .getPendingBookings();
  }

  Future<int>
      getCompletedBookings() {

    return _source
        .getCompletedBookings();
  }

  Future<double>
      getRevenue() {

    return _source
        .getTotalRevenue();
  }
}