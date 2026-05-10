import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/booking_model.dart';

import 'booking_status_chip.dart';
import 'booking_timeline.dart';

class BookingDrawer
    extends StatelessWidget {

  final BookingModel booking;

  const BookingDrawer({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {

    return Drawer(

      width: 480,

      child: SafeArea(

        child: Column(

          children: [

            ////////////////////////////////////////////////////
            /// HEADER

            Container(

              padding:
                  const EdgeInsets.all(
                20,
              ),

              decoration: BoxDecoration(

                color:
                    Colors.blue.shade700,
              ),

              child: Row(

                children: [

                  //////////////////////////////////////////////////
                  /// TITLE

                  Expanded(

                    child: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(

                          "Booking Details",

                          style: TextStyle(

                            color:
                                Colors.white,

                            fontSize: 22,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 6),

                        Text(

                          booking.bookingId,

                          style: TextStyle(

                            color:
                                Colors.white
                                    .withOpacity(
                              0.85,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  //////////////////////////////////////////////////
                  /// CLOSE

                  IconButton(

                    onPressed: () {

                      Navigator.pop(
                        context,
                      );
                    },

                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// CONTENT

            Expanded(

              child:
                  SingleChildScrollView(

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
                    /// STATUS

                    Row(

                      children: [

                        BookingStatusChip(
                          status:
                              booking
                                  .status
                                  .name,
                        ),

                        const Spacer(),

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

                          style: TextStyle(
                            color: Colors
                                .grey.shade600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 24),

                    //////////////////////////////////////////////////
                    /// PATIENT INFO

                    _sectionTitle(
                      "Patient Information",
                    ),

                    _infoCard(

                      children: [

                        _infoRow(
                          "Patient",
                          booking
                              .patientName,
                        ),

                        _infoRow(
                          "Mobile",
                          booking.mobile,
                        ),

                        _infoRow(
                          "Gender",
                          booking.gender,
                        ),

                        _infoRow(
                          "Age",
                          booking.age
                              .toString(),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 20),

                    //////////////////////////////////////////////////
                    /// ADDRESS

                    _sectionTitle(
                      "Collection Address",
                    ),

                    _infoCard(

                      children: [

                        _infoRow(
                          "Village",
                          booking.village,
                        ),

                        _infoRow(
                          "District",
                          booking.district,
                        ),

                        _infoRow(
                          "State",
                          booking.state,
                        ),

                        _infoRow(
                          "Address",
                          booking.address,
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 20),

                    //////////////////////////////////////////////////
                    /// TESTS

                    _sectionTitle(
                      "Tests",
                    ),

                    Container(

                      width:
                          double.infinity,

                      padding:
                          const EdgeInsets
                              .all(16),

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.white,

                        borderRadius:
                            BorderRadius
                                .circular(
                          16,
                        ),

                        border: Border.all(
                          color: Colors
                              .grey
                              .shade200,
                        ),
                      ),

                      child: Wrap(

                        spacing: 10,

                        runSpacing: 10,

                        children: booking
                            .tests
                            .map(

                          (test) {

                            return Container(

                              padding:
                                  const EdgeInsets
                                      .symmetric(

                                horizontal:
                                    12,

                                vertical: 8,
                              ),

                              decoration:
                                  BoxDecoration(

                                color:
                                    Colors
                                        .blue
                                        .shade50,

                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  30,
                                ),
                              ),

                              child: Text(
                                test,
                              ),
                            );
                          },
                        ).toList(),
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    //////////////////////////////////////////////////
                    /// TEAM

                    _sectionTitle(
                      "Assigned Team",
                    ),

                    _infoCard(

                      children: [

                        _infoRow(
                          "Phlebo",
                          booking
                                  .phleboName
                                  .isNotEmpty
                              ? booking
                                  .phleboName
                              : "-",
                        ),

                        _infoRow(
                          "Runner",
                          booking
                                  .runnerName
                                  .isNotEmpty
                              ? booking
                                  .runnerName
                              : "-",
                        ),

                        _infoRow(
                          "Lab",
                          booking.labName,
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 20),

                    //////////////////////////////////////////////////
                    /// PAYMENT

                    _sectionTitle(
                      "Payment",
                    ),

                    _infoCard(

                      children: [

                        _infoRow(
                          "Amount",
                          "₹${booking.amount}",
                        ),

                        _infoRow(
                          "Paid",
                          "₹${booking.paidAmount}",
                        ),

                        _infoRow(
                          "Due",
                          "₹${booking.dueAmount}",
                        ),

                        _infoRow(
                          "Payment Status",
                          booking
                              .paymentStatus
                              .name,
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 20),

                    //////////////////////////////////////////////////
                    /// TIMELINE

                    _sectionTitle(
                      "Booking Timeline",
                    ),

                    BookingTimeline(
                      booking: booking,
                    ),

                    const SizedBox(
                        height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// SECTION TITLE

  Widget _sectionTitle(
    String title,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 12,
      ),

      child: Text(

        title,

        style: const TextStyle(

          fontSize: 18,

          fontWeight:
              FontWeight.bold,
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// INFO CARD

  Widget _infoCard({

    required List<Widget>
        children,
  }) {

    return Container(

      width: double.infinity,

      padding:
          const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          16,
        ),

        border: Border.all(
          color:
              Colors.grey.shade200,
        ),
      ),

      child: Column(
        children: children,
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// INFO ROW

  Widget _infoRow(
    String title,
    String value,
  ) {

    return Padding(

      padding:
          const EdgeInsets.symmetric(
        vertical: 10,
      ),

      child: Row(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          SizedBox(

            width: 130,

            child: Text(

              title,

              style: TextStyle(
                color:
                    Colors.grey.shade600,
              ),
            ),
          ),

          Expanded(

            child: Text(

              value,

              style: const TextStyle(
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}