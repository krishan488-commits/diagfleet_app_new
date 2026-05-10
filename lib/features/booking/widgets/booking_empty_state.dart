import 'package:flutter/material.dart';

class BookingEmptyState
    extends StatelessWidget {

  final String? title;

  final String? subtitle;

  final VoidCallback? onCreate;

  const BookingEmptyState({

    super.key,

    this.title,

    this.subtitle,

    this.onCreate,
  });

  @override
  Widget build(BuildContext context) {

    return Center(

      child: Container(

        constraints:
            const BoxConstraints(
          maxWidth: 420,
        ),

        padding:
            const EdgeInsets.all(32),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            ////////////////////////////////////////////////////
            /// IMAGE / ICON

            Container(

              width: 120,
              height: 120,

              decoration: BoxDecoration(

                color:
                    Colors.blue.shade50,

                shape: BoxShape.circle,
              ),

              child: Icon(

                Icons.event_busy,

                size: 64,

                color:
                    Colors.blue.shade400,
              ),
            ),

            const SizedBox(height: 28),

            ////////////////////////////////////////////////////
            /// TITLE

            Text(

              title ??
                  "No Bookings Found",

              textAlign:
                  TextAlign.center,

              style: const TextStyle(

                fontSize: 24,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ////////////////////////////////////////////////////
            /// SUBTITLE

            Text(

              subtitle ??

                  "There are no bookings available right now. "
                  "Create a new booking to start operations.",

              textAlign:
                  TextAlign.center,

              style: TextStyle(

                fontSize: 15,

                height: 1.5,

                color:
                    Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 30),

            ////////////////////////////////////////////////////
            /// BUTTON

            if (onCreate != null)

              ElevatedButton.icon(

                style:
                    ElevatedButton
                        .styleFrom(

                  backgroundColor:
                      Colors.blue,

                  foregroundColor:
                      Colors.white,

                  padding:
                      const EdgeInsets
                          .symmetric(

                    horizontal: 24,

                    vertical: 16,
                  ),

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius
                            .circular(
                      14,
                    ),
                  ),
                ),

                onPressed: onCreate,

                icon: const Icon(
                  Icons.add,
                ),

                label: const Text(

                  "Create Booking",

                  style: TextStyle(
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}