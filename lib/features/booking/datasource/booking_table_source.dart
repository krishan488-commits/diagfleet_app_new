import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../controller/booking_controller.dart';
import '../models/booking_model.dart';

import 'booking_status_chip.dart';
import 'booking_action_buttons.dart';

class BookingTableSource
    extends DataTableSource {

  final BuildContext context;

  final BookingController controller;

  final List<BookingModel>
      bookings;

  BookingTableSource({

    required this.context,

    required this.controller,

    required this.bookings,
  });

  @override
  DataRow? getRow(int index) {

    if (index >= bookings.length) {
      return null;
    }

    final booking =
        bookings[index];

    final selected =
        controller.selectedBookingIds
            .contains(
      booking.id,
    );

    return DataRow(

      selected: selected,

      onSelectChanged: (_) {

        controller.toggleSelection(
          booking.id,
        );
      },

      cells: [

        ////////////////////////////////////////////////////////
        /// BOOKING ID

        DataCell(

          Text(

            booking.bookingId,

            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),

        ////////////////////////////////////////////////////////
        /// PATIENT

        DataCell(

          Column(

            mainAxisAlignment:
                MainAxisAlignment
                    .center,

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              Text(

                booking.patientName,

                style: const TextStyle(
                  fontWeight:
                      FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Text(

                booking.mobile,

                style: TextStyle(

                  fontSize: 12,

                  color: Colors
                      .grey.shade600,
                ),
              ),
            ],
          ),
        ),

        ////////////////////////////////////////////////////////
        /// VILLAGE

        DataCell(
          Text(booking.village),
        ),

        ////////////////////////////////////////////////////////
        /// TESTS

        DataCell(

          SizedBox(

            width: 180,

            child: Text(

              booking.tests.join(
                ", ",
              ),

              maxLines: 1,

              overflow:
                  TextOverflow
                      .ellipsis,
            ),
          ),
        ),

        ////////////////////////////////////////////////////////
        /// AMOUNT

        DataCell(

          Text(

            "₹${booking.amount.toStringAsFixed(0)}",

            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),

        ////////////////////////////////////////////////////////
        /// STATUS

        DataCell(

          BookingStatusChip(

            status:
                booking.status.name,
          ),
        ),

        ////////////////////////////////////////////////////////
        /// PHLEBO

        DataCell(

          Text(

            booking.phleboName
                    .isNotEmpty

                ? booking.phleboName

                : "-",
          ),
        ),

        ////////////////////////////////////////////////////////
        /// RUNNER

        DataCell(

          Text(

            booking.runnerName
                    .isNotEmpty

                ? booking.runnerName

                : "-",
          ),
        ),

        ////////////////////////////////////////////////////////
        /// DATE

        DataCell(

          Text(

            booking.createdAt !=
                    null

                ? DateFormat(
                    "dd MMM yyyy",
                  ).format(
                    booking
                        .createdAt!,
                  )

                : "-",
          ),
        ),

        ////////////////////////////////////////////////////////
        /// ACTIONS

        DataCell(

          BookingActionButtons(

            booking: booking,

            controller:
                controller,
          ),
        ),
      ],
    );
  }

  ////////////////////////////////////////////////////////////
  /// COUNTS

  @override
  bool get isRowCountApproximate =>
      false;

  @override
  int get rowCount =>
      bookings.length;

  @override
  int get selectedRowCount =>
      controller
          .selectedBookingIds
          .length;
}