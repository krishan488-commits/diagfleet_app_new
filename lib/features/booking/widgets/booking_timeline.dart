import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/booking_model.dart';

class BookingTimeline
    extends StatelessWidget {

  final BookingModel booking;

  const BookingTimeline({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {

    final steps = _timelineSteps();

    return Container(

      width: double.infinity,

      padding:
          const EdgeInsets.all(18),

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

        children:

            List.generate(
          steps.length,
          (index) {

            final step =
                steps[index];

            final isLast =
                index ==
                    steps.length - 1;

            return _timelineItem(

              title: step.title,

              subtitle:
                  step.subtitle,

              isCompleted:
                  step.completed,

              isLast: isLast,
            );
          },
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// TIMELINE DATA

  List<_TimelineStep>
      _timelineSteps() {

    return [

      ////////////////////////////////////////////////////////
      /// CREATED

      _TimelineStep(

        title:
            "Booking Created",

        subtitle:
            booking.createdAt != null
                ? _format(
                    booking
                        .createdAt!,
                  )
                : "Pending",

        completed:
            booking.createdAt != null,
      ),

      ////////////////////////////////////////////////////////
      /// CONFIRMED

      _TimelineStep(

        title:
            "Booking Confirmed",

        subtitle:
            booking.status.index >=
                    BookingStatus
                        .confirmed
                        .index
                ? "Confirmed"
                : "Waiting",

        completed:
            booking.status.index >=
                BookingStatus
                    .confirmed
                    .index,
      ),

      ////////////////////////////////////////////////////////
      /// PHLEBO

      _TimelineStep(

        title:
            "Phlebo Assigned",

        subtitle:
            booking.phleboName
                    .isNotEmpty
                ? booking
                    .phleboName
                : "Not Assigned",

        completed:
            booking.status.index >=
                BookingStatus
                    .phleboAssigned
                    .index,
      ),

      ////////////////////////////////////////////////////////
      /// SAMPLE

      _TimelineStep(

        title:
            "Sample Collected",

        subtitle:
            booking.sampleCollectedAt !=
                    null
                ? _format(
                    booking
                        .sampleCollectedAt!,
                  )
                : "Pending",

        completed:
            booking.status.index >=
                BookingStatus
                    .sampleCollected
                    .index,
      ),

      ////////////////////////////////////////////////////////
      /// TRANSIT

      _TimelineStep(

        title:
            "In Transit",

        subtitle:
            booking.status.index >=
                    BookingStatus
                        .inTransit
                        .index
                ? "Transit Started"
                : "Pending",

        completed:
            booking.status.index >=
                BookingStatus
                    .inTransit
                    .index,
      ),

      ////////////////////////////////////////////////////////
      /// PROCESSING

      _TimelineStep(

        title:
            "Lab Processing",

        subtitle:
            booking.status.index >=
                    BookingStatus
                        .processing
                        .index
                ? "Processing"
                : "Pending",

        completed:
            booking.status.index >=
                BookingStatus
                    .processing
                    .index,
      ),

      ////////////////////////////////////////////////////////
      /// COMPLETED

      _TimelineStep(

        title:
            "Booking Completed",

        subtitle:
            booking.completedAt !=
                    null
                ? _format(
                    booking
                        .completedAt!,
                  )
                : "Pending",

        completed:
            booking.status.index >=
                BookingStatus
                    .completed
                    .index,
      ),
    ];
  }

  ////////////////////////////////////////////////////////////
  /// TIMELINE ITEM

  Widget _timelineItem({

    required String title,

    required String subtitle,

    required bool isCompleted,

    required bool isLast,
  }) {

    return Row(

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        //////////////////////////////////////////////////////
        /// LEFT LINE

        Column(

          children: [

            ////////////////////////////////////////////////////
            /// DOT

            Container(

              width: 18,
              height: 18,

              decoration: BoxDecoration(

                color: isCompleted
                    ? Colors.green
                    : Colors.grey.shade300,

                shape: BoxShape.circle,
              ),

              child: isCompleted

                  ? const Icon(
                      Icons.check,
                      size: 12,
                      color: Colors.white,
                    )

                  : null,
            ),

            ////////////////////////////////////////////////////
            /// LINE

            if (!isLast)

              Container(

                width: 2,
                height: 55,

                color: isCompleted
                    ? Colors.green
                    : Colors.grey.shade300,
              ),
          ],
        ),

        const SizedBox(width: 14),

        //////////////////////////////////////////////////////
        /// CONTENT

        Expanded(

          child: Padding(

            padding:
                const EdgeInsets.only(
              bottom: 24,
            ),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                //////////////////////////////////////////////////
                /// TITLE

                Text(

                  title,

                  style: TextStyle(

                    fontSize: 15,

                    fontWeight:
                        FontWeight.w700,

                    color: isCompleted
                        ? Colors.black
                        : Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                //////////////////////////////////////////////////
                /// SUBTITLE

                Text(

                  subtitle,

                  style: TextStyle(

                    fontSize: 13,

                    color: Colors
                        .grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  ////////////////////////////////////////////////////////////
  /// DATE FORMAT

  String _format(
    DateTime date,
  ) {

    return DateFormat(
      "dd MMM yyyy, hh:mm a",
    ).format(date);
  }
}

////////////////////////////////////////////////////////////
/// MODEL

class _TimelineStep {

  final String title;

  final String subtitle;

  final bool completed;

  _TimelineStep({

    required this.title,

    required this.subtitle,

    required this.completed,
  });
}