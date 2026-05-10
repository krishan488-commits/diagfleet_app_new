import 'dart:async';

import 'package:flutter/material.dart';

import '../models/booking_model.dart';
import '../service/booking_service.dart';

class BookingController
    extends ChangeNotifier {

  ////////////////////////////////////////////////////////////
  /// SERVICE

  final BookingService _service =
      BookingService();

  ////////////////////////////////////////////////////////////
  /// STATE

  bool loading = false;

  ////////////////////////////////////////////////////////////
  /// BOOKINGS

  List<BookingModel> bookings = [];

  List<BookingModel>
      filteredBookings = [];

  ////////////////////////////////////////////////////////////
  /// SELECTION

  final Set<String>
      selectedBookingIds = {};

  ////////////////////////////////////////////////////////////
  /// KPI

  int totalBookings = 0;

  int todayBookings = 0;

  int pendingBookings = 0;

  int completedBookings = 0;

  double revenue = 0;

  ////////////////////////////////////////////////////////////
  /// FILTERS

  String search = '';

  String status = '';

  String village = '';

  String phleboId = '';

  String runnerId = '';

  ////////////////////////////////////////////////////////////
  /// STREAM

  StreamSubscription? _stream;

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

    _stream = _service
        .streamBookings()
        .listen(

      (data) {

        bookings = data;

        applyFilters();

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

  Future<void> loadKPI() async {

    totalBookings =
        await _service
            .getTotalBookings();

    todayBookings =
        await _service
            .getTodayBookings();

    pendingBookings =
        await _service
            .getPendingBookings();

    completedBookings =
        await _service
            .getCompletedBookings();

    revenue =
        await _service
            .getRevenue();

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// FILTERS

  void applyFilters() {

    filteredBookings =
        bookings.where((b) {

      ////////////////////////////////////////////////////////
      /// SEARCH

      final q =
          search.toLowerCase();

      final searchMatch =

          q.isEmpty ||

          b.patientName
              .toLowerCase()
              .contains(q) ||

          b.mobile
              .toLowerCase()
              .contains(q) ||

          b.bookingId
              .toLowerCase()
              .contains(q) ||

          b.village
              .toLowerCase()
              .contains(q);

      ////////////////////////////////////////////////////////
      /// STATUS

      final statusMatch =

          status.isEmpty ||

          b.status.name ==
              status;

      ////////////////////////////////////////////////////////
      /// VILLAGE

      final villageMatch =

          village.isEmpty ||

          b.village
              .toLowerCase()
              .contains(
                village
                    .toLowerCase(),
              );

      ////////////////////////////////////////////////////////
      /// PHLEBO

      final phleboMatch =

          phleboId.isEmpty ||

          b.phleboId ==
              phleboId;

      ////////////////////////////////////////////////////////
      /// RUNNER

      final runnerMatch =

          runnerId.isEmpty ||

          b.runnerId ==
              runnerId;

      return

          searchMatch &&

          statusMatch &&

          villageMatch &&

          phleboMatch &&

          runnerMatch;

    }).toList();

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// SEARCH

  void setSearch(
    String value,
  ) {

    search = value;

    applyFilters();
  }

  ////////////////////////////////////////////////////////////
  /// STATUS

  void setStatus(
    String value,
  ) {

    status = value;

    applyFilters();
  }

  ////////////////////////////////////////////////////////////
  /// VILLAGE

  void setVillage(
    String value,
  ) {

    village = value;

    applyFilters();
  }

  ////////////////////////////////////////////////////////////
  /// PHLEBO

  void setPhlebo(
    String value,
  ) {

    phleboId = value;

    applyFilters();
  }

  ////////////////////////////////////////////////////////////
  /// RUNNER

  void setRunner(
    String value,
  ) {

    runnerId = value;

    applyFilters();
  }

  ////////////////////////////////////////////////////////////
  /// RESET

  void clearFilters() {

    search = '';

    status = '';

    village = '';

    phleboId = '';

    runnerId = '';

    applyFilters();
  }

  ////////////////////////////////////////////////////////////
  /// SELECT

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

    for (final b
        in filteredBookings) {

      selectedBookingIds
          .add(b.id);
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

      await _service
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

      await _service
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

    await _service.deleteBooking(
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

      await _service.bulkDelete(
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

    await _service.assignPhlebo(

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

    await _service.assignRunner(

      bookingId: bookingId,

      runnerId: runnerId,

      runnerName: runnerName,
    );
  }

  ////////////////////////////////////////////////////////////
  /// STATUS UPDATE

  Future<void> updateStatus({

    required String bookingId,

    required BookingStatus status,
  }) async {

    await _service.updateStatus(

      bookingId: bookingId,

      status: status,
    );

    await loadKPI();
  }

  ////////////////////////////////////////////////////////////
  /// DISPOSE

  @override
  void dispose() {

    _stream?.cancel();

    super.dispose();
  }
}