import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/booking_model.dart';

import '../providers/booking_provider.dart';

import '../widgets/booking_activity_log.dart';
import '../widgets/booking_info_card.dart';
import '../widgets/booking_notes_panel.dart';
import '../widgets/booking_payment_card.dart';
import '../widgets/booking_reports_card.dart';
import '../widgets/booking_timeline.dart';

class BookingDetailsScreen
    extends StatelessWidget {

  final BookingModel booking;

  const BookingDetailsScreen({

    super.key,

    required this.booking,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey.shade100,

      appBar: AppBar(

        elevation: 0,

        backgroundColor:
            Colors.white,

        foregroundColor:
            Colors.black,

        title: Column(

          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            const Text(

              "Booking Details",

              style: TextStyle(

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            Text(

              booking.bookingId,

              style: TextStyle(

                fontSize: 13,

                color:
                    Colors.grey.shade600,
              ),
            ),
          ],
        ),

        actions: [

          //////////////////////////////////////////////////////
          /// STATUS

          Container(

            margin:
                const EdgeInsets.only(
              right: 20,
            ),

            padding:
                const EdgeInsets.symmetric(

              horizontal: 14,

              vertical: 8,
            ),

            decoration:
                BoxDecoration(

              color:
                  _statusColor(
                    booking.status.name,
                  ).withOpacity(
                    0.12,
                  ),

              borderRadius:
                  BorderRadius.circular(
                12,
              ),
            ),

            child: Text(

              booking.status.name
                  .toUpperCase(),

              style: TextStyle(

                color:
                    _statusColor(
                  booking.status.name,
                ),

                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      //////////////////////////////////////////////////////////
      /// BODY

      body: Consumer<
          BookingProvider>(

        builder:
            (context, provider, _) {

          return SingleChildScrollView(

            padding:
                const EdgeInsets.all(
              20,
            ),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                //////////////////////////////////////////////////
                /// TOP GRID

                Row(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    //////////////////////////////////////////////////
                    /// LEFT

                    Expanded(

                      flex: 2,

                      child: Column(

                        children: [

                          //////////////////////////////////////////////////
                          /// INFO

                          BookingInfoCard(
                            booking:
                                booking,
                          ),

                          const SizedBox(
                              height: 20),

                          //////////////////////////////////////////////////
                          /// TIMELINE

                          BookingTimeline(
                            booking:
                                booking,
                          ),

                          const SizedBox(
                              height: 20),

                          //////////////////////////////////////////////////
                          /// NOTES

                          BookingNotesPanel(
                            bookingId:
                                booking.id,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 20),

                    //////////////////////////////////////////////////
                    /// RIGHT

                    Expanded(

                      child: Column(

                        children: [

                          //////////////////////////////////////////////////
                          /// PAYMENT

                          BookingPaymentCard(
                            booking:
                                booking,
                          ),

                          const SizedBox(
                              height: 20),

                          //////////////////////////////////////////////////
                          /// REPORTS

                          BookingReportsCard(
                            booking:
                                booking,
                          ),

                          const SizedBox(
                              height: 20),

                          //////////////////////////////////////////////////
                          /// ACTIVITY

                          BookingActivityLog(
                            bookingId:
                                booking.id,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  //////////////////////////////////////////////////////////////
  /// STATUS COLOR

  Color _statusColor(
    String status,
  ) {

    switch (status) {

      case "pending":
        return Colors.orange;

      case "sampleCollected":
        return Colors.blue;

      case "completed":
        return Colors.green;

      case "cancelled":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }
}