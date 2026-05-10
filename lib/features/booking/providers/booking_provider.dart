import 'dart:async';

import 'package:flutter/material.dart';

import '../models/booking_model.dart';
import '../repository/booking_repository.dart';

class BookingProvider
    extends ChangeNotifier {

  ////////////////////////////////////////////////////////////
  /// REPOSITORY

  final BookingRepository
      _repository =
          BookingRepository();

  ////////////////////////////////////////////////////////////
  /// LOADING

  bool loading = false;

  ////////////////////////////////////////////////////////////
  /// BOOKINGS

  List<BookingModel>
      bookings = [];

  ////////////////////////////////////////////////////////////
  /// FILTERED

  List<BookingModel>
      filteredBookings = [];

  ////////////////////////////////////////////////////////////
  /// SELECTION

  final Set<String>
      selectedBookingIds = {};

  ////////////////////////////////////////////////////////////
  /// FILTERS

  String search = '';

  String status = '';

  String village = '';

  String phleboId = '';

  String runnerId = '';

  ////////////////////////////////////////////////////////////
  /// KPI

  int totalBookings = 0;

  int todayBookings = 0;

  int pendingBookings = 0;

  int completedBookings = 0;

  double revenue = 0;

  ////////////////////////////////////////////////////////////
  /// STREAM

  StreamSubscription?
      _stream;

  ////////////////////////////////////////////////////////////
  /// INIT

  Future<void> init() async {

    await loadKPI();

    streamBookings();
  }

  ////////////////////////////////////////////////////////////
  /// STREAM BOOKINGS

  void streamBookings() {

    _stream?.cancel();

    loading = true;

    notifyListeners();

    _stream = _repository

        .streamBookings(

      search: search,

      status: status,

      village: village,

      phleboId: phleboId,

      runnerId: runnerId,
    )

        .listen(

      (data) {

        bookings = data;

        filteredBookings =
            data;

        loading = false;

        notifyListeners();
      },

      onError: (e) {

        debugPrint(
          "BOOKING STREAM ERROR: $e",
        );

        loading = false;

        notifyListeners();
      },
    );
  }

  ////////////////////////////////////////////////////////////
  /// KPI

  Future<void> loadKPI()
      async {

    totalBookings =
        await _repository
            .getTotalBookings();

    todayBookings =
        await _repository
            .getTodayBookings();

    pendingBookings =
        await _repository
            .getPendingBookings();

    completedBookings =
        await _repository
            .getCompletedBookings();

    revenue =
        await _repository
            .getRevenue();

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// FILTERS

  void setSearch(
    String value,
  ) {

    search = value;

    streamBookings();
  }

  void setStatus(
    String value,
  ) {

    status = value;

    streamBookings();
  }

  void setVillage(
    String value,
  ) {

    village = value;

    streamBookings();
  }

  void setPhlebo(
    String value,
  ) {

    phleboId = value;

    streamBookings();
  }

  void setRunner(
    String value,
  ) {

    runnerId = value;

    streamBookings();
  }

  ////////////////////////////////////////////////////////////
  /// RESET FILTERS

  void clearFilters() {

    search = '';

    status = '';

    village = '';

    phleboId = '';

    runnerId = '';

    streamBookings();
  }

  ////////////////////////////////////////////////////////////
  /// SELECTION

  void toggleSelection(
    String id,
  ) {

    if (selectedBookingIds
        .contains(id)) {

      selectedBookingIds
          .remove(id);

    } else {

      selectedBookingIds
          .add(id);
    }

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// SELECT ALL

  void selectAll() {

    selectedBookingIds.clear();

    for (final booking
        in filteredBookings) {

      selectedBookingIds
          .add(booking.id);
    }

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// CLEAR SELECTION

  void clearSelection() {

    selectedBookingIds.clear();

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// CREATE

  Future<void> createBooking(
    BookingModel booking,
  ) async {

    loading = true;

    notifyListeners();

    try {

      await _repository
          .createBooking(
        booking,
      );

      await loadKPI();

    } finally {

      loading = false;

      notifyListeners();
    }
  }

  ////////////////////////////////////////////////////////////
  /// UPDATE

  Future<void> updateBooking({

    required String bookingId,

    required Map<String, dynamic>
        data,
  }) async {

    loading = true;

    notifyListeners();

    try {

      await _repository
          .updateBooking(

        bookingId: bookingId,

        data: data,
      );

      await loadKPI();

    } finally {

      loading = false;

      notifyListeners();
    }
  }

  ////////////////////////////////////////////////////////////
  /// DELETE

  Future<void> deleteBooking(
    String bookingId,
  ) async {

    await _repository
        .deleteBooking(
      bookingId,
    );

    selectedBookingIds
        .remove(bookingId);

    await loadKPI();

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// BULK DELETE

  Future<void> bulkDelete()
      async {

    loading = true;

    notifyListeners();

    try {

      await _repository
          .bulkDelete(

        selectedBookingIds
            .toList(),
      );

      selectedBookingIds.clear();

      await loadKPI();

    } finally {

      loading = false;

      notifyListeners();
    }
  }

  ////////////////////////////////////////////////////////////
  /// ASSIGN PHLEBO

  Future<void> assignPhlebo({

    required String bookingId,

    required String phleboId,

    required String phleboName,
  }) async {

    await _repository
        .assignPhlebo(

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
  }) async {

    await _repository
        .assignRunner(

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
  }) async {

    await _repository
        .updateStatus(

      bookingId: bookingId,

      status: status,
    );

    await loadKPI();
  }

  ////////////////////////////////////////////////////////////
  /// PAYMENT

  Future<void> collectPayment({

    required String bookingId,

    required double paidAmount,

    required String method,
  }) async {

    await _repository
        .collectPayment(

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
  }) async {

    await _repository
        .markReportUploaded(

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
  }) async {

    await _repository
        .addNote(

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

    return _repository
        .streamNotes(
      bookingId,
    );
  }

  ////////////////////////////////////////////////////////////
  /// STREAM ACTIVITY

  streamActivity(
    String bookingId,
  ) {

    return _repository
        .streamActivity(
      bookingId,
    );
  }

  ////////////////////////////////////////////////////////////
  /// DISPOSE

  @override
  void dispose() {

    _stream?.cancel();

    super.dispose();
  }
}