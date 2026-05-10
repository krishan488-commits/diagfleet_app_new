import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../controller/booking_controller.dart';
import '../models/booking_model.dart';

import 'booking_status_chip.dart';
import 'booking_action_buttons.dart';

class BookingTable
    extends StatelessWidget {

  final BookingController controller;

  const BookingTable({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {

    //////////////////////////////////////////////////////////
    /// LOADING

    if (controller.loading) {

      return const SizedBox(

        height: 400,

        child: Center(
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    //////////////////////////////////////////////////////////
    /// EMPTY

    if (controller
        .filteredBookings
        .isEmpty) {

      return SizedBox(

        height: 350,

        child: Center(

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              Icon(
                Icons.event_busy,
                size: 70,
                color:
                    Colors.grey.shade400,
              ),

              const SizedBox(height: 14),

              Text(

                "No bookings found",

                style: TextStyle(
                  fontSize: 18,
                  color:
                      Colors.grey.shade700,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    //////////////////////////////////////////////////////////
    /// TABLE

    return SingleChildScrollView(

      scrollDirection: Axis.horizontal,

      child: SizedBox(

        width: 1500,

        child: Column(

          children: [

            ////////////////////////////////////////////////////
            /// TABLE HEADER

            Container(

              height: 54,

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
              ),

              decoration: BoxDecoration(

                color: Colors.grey.shade100,

                border: Border(

                  bottom: BorderSide(
                    color:
                        Colors.grey.shade300,
                  ),
                ),
              ),

              child: Row(
                children: [

                  _headerCheckbox(),

                  _header(
                    "Booking ID",
                    140,
                  ),

                  _header(
                    "Patient",
                    180,
                  ),

                  _header(
                    "Mobile",
                    130,
                  ),

                  _header(
                    "Village",
                    140,
                  ),

                  _header(
                    "Tests",
                    180,
                  ),

                  _header(
                    "Amount",
                    100,
                  ),

                  _header(
                    "Status",
                    140,
                  ),

                  _header(
                    "Phlebo",
                    140,
                  ),

                  _header(
                    "Runner",
                    140,
                  ),

                  _header(
                    "Created",
                    130,
                  ),

                  _header(
                    "Actions",
                    170,
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// ROWS

            ...controller.filteredBookings
                .map(
              (booking) {

                return _row(
                  context,
                  booking,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// HEADER CELL

  Widget _header(
    String title,
    double width,
  ) {

    return SizedBox(

      width: width,

      child: Text(

        title,

        style: const TextStyle(
          fontWeight:
              FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// HEADER CHECKBOX

  Widget _headerCheckbox() {

    final isAllSelected =

        controller.selectedBookingIds
                .length ==
            controller
                .filteredBookings
                .length

        &&

        controller
            .filteredBookings
            .isNotEmpty;

    return SizedBox(

      width: 50,

      child: Checkbox(

        value: isAllSelected,

        onChanged: (_) {

          if (isAllSelected) {

            controller
                .clearSelection();

          } else {

            controller
                .selectAll();
          }
        },
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// ROW

  Widget _row(
    BuildContext context,
    BookingModel booking,
  ) {

    final isSelected = controller
        .selectedBookingIds
        .contains(booking.id);

    return Container(

      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
      ),

      height: 72,

      decoration: BoxDecoration(

        color: isSelected
            ? Colors.blue.shade50
            : Colors.white,

        border: Border(

          bottom: BorderSide(
            color:
                Colors.grey.shade200,
          ),
        ),
      ),

      child: Row(
        children: [

          //////////////////////////////////////////////////////
          /// CHECKBOX

          SizedBox(

            width: 50,

            child: Checkbox(

              value: isSelected,

              onChanged: (_) {

                controller
                    .toggleSelection(
                  booking.id,
                );
              },
            ),
          ),

          //////////////////////////////////////////////////////
          /// BOOKING ID

          _cell(
            booking.bookingId,
            140,
          ),

          //////////////////////////////////////////////////////
          /// PATIENT

          SizedBox(

            width: 180,

            child: Column(

              mainAxisAlignment:
                  MainAxisAlignment.center,

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(

                  booking.patientName,

                  overflow:
                      TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(

                  booking.gender,

                  style: TextStyle(
                    fontSize: 12,
                    color: Colors
                        .grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          //////////////////////////////////////////////////////
          /// MOBILE

          _cell(
            booking.mobile,
            130,
          ),

          //////////////////////////////////////////////////////
          /// VILLAGE

          _cell(
            booking.village,
            140,
          ),

          //////////////////////////////////////////////////////
          /// TESTS

          SizedBox(

            width: 180,

            child: Text(

              booking.tests.join(", "),

              overflow:
                  TextOverflow.ellipsis,

              maxLines: 1,
            ),
          ),

          //////////////////////////////////////////////////////
          /// AMOUNT

          SizedBox(

            width: 100,

            child: Text(

              "₹${booking.amount}",

              style: const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          //////////////////////////////////////////////////////
          /// STATUS

          SizedBox(

            width: 140,

            child: BookingStatusChip(
              status: booking.status,
            ),
          ),

          //////////////////////////////////////////////////////
          /// PHLEBO

          _cell(
            booking.phleboName
                    ?.isNotEmpty ==
                true
                ? booking.phleboName!
                : "-",
            140,
          ),

          //////////////////////////////////////////////////////
          /// RUNNER

          _cell(
            booking.runnerName
                    ?.isNotEmpty ==
                true
                ? booking.runnerName!
                : "-",
            140,
          ),

          //////////////////////////////////////////////////////
          /// CREATED

          SizedBox(

            width: 130,

            child: Text(

              DateFormat(
                "dd MMM yyyy",
              ).format(
                booking.createdAt,
              ),

              style: TextStyle(
                color:
                    Colors.grey.shade700,
              ),
            ),
          ),

          //////////////////////////////////////////////////////
          /// ACTIONS

          SizedBox(

            width: 170,

            child:
                BookingActionButtons(
              booking: booking,
              controller:
                  controller,
            ),
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// CELL

  Widget _cell(
    String text,
    double width,
  ) {

    return SizedBox(

      width: width,

      child: Text(

        text,

        overflow:
            TextOverflow.ellipsis,

        maxLines: 1,
      ),
    );
  }
}