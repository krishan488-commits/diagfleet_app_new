import 'package:flutter/material.dart';

import '../controller/booking_controller.dart';

class BookingKpiCards
    extends StatelessWidget {

  final BookingController controller;

  const BookingKpiCards({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {

    return Wrap(

      spacing: 16,

      runSpacing: 16,

      children: [

        //////////////////////////////////////////////////////
        /// TOTAL BOOKINGS

        _card(

          title: "Total Bookings",

          value:
              controller.totalBookings
                  .toString(),

          icon: Icons.calendar_today,

          color: Colors.blue,
        ),

        //////////////////////////////////////////////////////
        /// TODAY BOOKINGS

        _card(

          title: "Today",

          value:
              controller.todayBookings
                  .toString(),

          icon:
              Icons.today_rounded,

          color: Colors.deepPurple,
        ),

        //////////////////////////////////////////////////////
        /// PENDING

        _card(

          title: "Pending",

          value:
              controller.pendingBookings
                  .toString(),

          icon:
              Icons.pending_actions,

          color: Colors.orange,
        ),

        //////////////////////////////////////////////////////
        /// COMPLETED

        _card(

          title: "Completed",

          value:
              controller.completedBookings
                  .toString(),

          icon:
              Icons.check_circle,

          color: Colors.green,
        ),

        //////////////////////////////////////////////////////
        /// REVENUE

        _card(

          title: "Revenue",

          value:
              "₹${controller.revenue.toStringAsFixed(0)}",

          icon:
              Icons.currency_rupee,

          color: Colors.teal,
        ),
      ],
    );
  }

  ////////////////////////////////////////////////////////////
  /// KPI CARD

  Widget _card({

    required String title,

    required String value,

    required IconData icon,

    required Color color,
  }) {

    return Container(

      width: 240,

      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        boxShadow: [

          BoxShadow(

            color: Colors.black
                .withOpacity(0.04),

            blurRadius: 10,

            offset:
                const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          ////////////////////////////////////////////////////
          /// TOP ROW

          Row(

            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

            children: [

              Container(

                padding:
                    const EdgeInsets
                        .all(12),

                decoration:
                    BoxDecoration(

                  color:
                      color.withOpacity(
                    0.12,
                  ),

                  borderRadius:
                      BorderRadius
                          .circular(
                    14,
                  ),
                ),

                child: Icon(

                  icon,

                  color: color,

                  size: 26,
                ),
              ),

              Icon(
                Icons.trending_up,
                color:
                    Colors.green.shade400,
              ),
            ],
          ),

          const SizedBox(height: 20),

          ////////////////////////////////////////////////////
          /// VALUE

          Text(

            value,

            style: const TextStyle(

              fontSize: 28,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          ////////////////////////////////////////////////////
          /// TITLE

          Text(

            title,

            style: TextStyle(

              fontSize: 14,

              color:
                  Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}