import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/booking_model.dart';

import '../providers/booking_provider.dart';

import '../screens/booking_details_screen.dart';
import '../screens/edit_booking_screen.dart';

import 'assign_phlebo_dialog.dart';
import 'assign_runner_dialog.dart';
import 'payment_dialog.dart';

class BookingActionButtons
    extends StatelessWidget {

  final BookingModel booking;

  const BookingActionButtons({

    super.key,

    required this.booking,
  });

  @override
  Widget build(BuildContext context) {

    final provider =
        context.read<
            BookingProvider>();

    return Row(

      children: [

        ////////////////////////////////////////////////////////
        /// VIEW

        _icon(

          context,

          tooltip: "View",

          icon: Icons.visibility,

          color: Colors.blue,

          onTap: () {

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (_) {

                  return BookingDetailsScreen(
                    booking: booking,
                  );
                },
              ),
            );
          },
        ),

        ////////////////////////////////////////////////////////
        /// EDIT

        _icon(

          context,

          tooltip: "Edit",

          icon: Icons.edit,

          color: Colors.orange,

          onTap: () {

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (_) {

                  return EditBookingScreen(
                    booking: booking,
                  );
                },
              ),
            );
          },
        ),

        ////////////////////////////////////////////////////////
        /// MORE MENU

        PopupMenuButton<String>(

          tooltip: "More Actions",

          shape:
              RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(
              16,
            ),
          ),

          onSelected: (value)
              async {

            ////////////////////////////////////////////////////
            /// ASSIGN PHLEBO

            if (value ==
                "assign_phlebo") {

              showDialog(

                context: context,

                builder: (_) {

                  return AssignPhleboDialog(
                    bookingId:
                        booking.id,
                  );
                },
              );
            }

            ////////////////////////////////////////////////////
            /// ASSIGN RUNNER

            if (value ==
                "assign_runner") {

              showDialog(

                context: context,

                builder: (_) {

                  return AssignRunnerDialog(
                    bookingId:
                        booking.id,
                  );
                },
              );
            }

            ////////////////////////////////////////////////////
            /// SAMPLE COLLECTED

            if (value ==
                "mark_collected") {

              await provider
                  .updateStatus(

                bookingId:
                    booking.id,

                status:
                    BookingStatus
                        .sampleCollected,
              );

              if (context.mounted) {

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(

                  const SnackBar(

                    content: Text(
                      "Sample collected successfully",
                    ),
                  ),
                );
              }
            }

            ////////////////////////////////////////////////////
            /// COMPLETED

            if (value ==
                "mark_completed") {

              await provider
                  .updateStatus(

                bookingId:
                    booking.id,

                status:
                    BookingStatus
                        .completed,
              );

              if (context.mounted) {

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(

                  const SnackBar(

                    content: Text(
                      "Booking marked completed",
                    ),
                  ),
                );
              }
            }

            ////////////////////////////////////////////////////
            /// PAYMENT

            if (value ==
                "payment") {

              showDialog(

                context: context,

                builder: (_) {

                  return PaymentDialog(
                    booking: booking,
                  );
                },
              );
            }

            ////////////////////////////////////////////////////
            /// REPORT

            if (value ==
                "report") {

              ScaffoldMessenger.of(
                      context)
                  .showSnackBar(

                const SnackBar(

                  content: Text(
                    "Report upload module coming next",
                  ),
                ),
              );
            }

            ////////////////////////////////////////////////////
            /// PRINT

            if (value ==
                "print") {

              ScaffoldMessenger.of(
                      context)
                  .showSnackBar(

                SnackBar(

                  content: Text(
                    "Printing invoice for ${booking.bookingId}",
                  ),
                ),
              );
            }

            ////////////////////////////////////////////////////
            /// COPY BOOKING ID

            if (value ==
                "copy") {

              await Clipboard.setData(

                ClipboardData(
                  text:
                      booking.bookingId,
                ),
              );

              if (context.mounted) {

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(

                  SnackBar(

                    content: Text(
                      "Booking ID copied: ${booking.bookingId}",
                    ),
                  ),
                );
              }
            }

            ////////////////////////////////////////////////////
            /// DELETE

            if (value ==
                "delete") {

              final confirm =
                  await showDialog<bool>(

                context: context,

                builder: (_) {

                  return AlertDialog(

                    title: const Text(
                      "Delete Booking",
                    ),

                    content:
                        const Text(
                      "Are you sure you want to delete this booking?",
                    ),

                    actions: [

                      TextButton(

                        onPressed: () {

                          Navigator.pop(
                            context,
                            false,
                          );
                        },

                        child: const Text(
                          "Cancel",
                        ),
                      ),

                      ElevatedButton(

                        style:
                            ElevatedButton
                                .styleFrom(

                          backgroundColor:
                              Colors.red,
                        ),

                        onPressed: () {

                          Navigator.pop(
                            context,
                            true,
                          );
                        },

                        child: const Text(
                          "Delete",
                        ),
                      ),
                    ],
                  );
                },
              );

              //////////////////////////////////////////////////
              /// CONFIRMED

              if (confirm == true) {

                await provider
                    .deleteBooking(
                  booking.id,
                );

                if (context.mounted) {

                  ScaffoldMessenger.of(
                          context)
                      .showSnackBar(

                    const SnackBar(

                      content: Text(
                        "Booking deleted successfully",
                      ),
                    ),
                  );
                }
              }
            }
          },

          //////////////////////////////////////////////////////
          /// MENU ITEMS

          itemBuilder: (_) => [

            ////////////////////////////////////////////////////
            /// ASSIGN PHLEBO

            const PopupMenuItem(

              value:
                  "assign_phlebo",

              child: Row(

                children: [

                  Icon(
                    Icons.bloodtype,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Assign Phlebo",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// ASSIGN RUNNER

            const PopupMenuItem(

              value:
                  "assign_runner",

              child: Row(

                children: [

                  Icon(
                    Icons.local_shipping,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Assign Runner",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// SAMPLE COLLECTED

            const PopupMenuItem(

              value:
                  "mark_collected",

              child: Row(

                children: [

                  Icon(
                    Icons.science,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Sample Collected",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// COMPLETED

            const PopupMenuItem(

              value:
                  "mark_completed",

              child: Row(

                children: [

                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Mark Completed",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// PAYMENT

            const PopupMenuItem(

              value: "payment",

              child: Row(

                children: [

                  Icon(
                    Icons.payments,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Collect Payment",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// REPORT

            const PopupMenuItem(

              value: "report",

              child: Row(

                children: [

                  Icon(
                    Icons.upload_file,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Upload Report",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// PRINT

            const PopupMenuItem(

              value: "print",

              child: Row(

                children: [

                  Icon(
                    Icons.print,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Print Invoice",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// COPY BOOKING ID

            const PopupMenuItem(

              value: "copy",

              child: Row(

                children: [

                  Icon(
                    Icons.copy,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(
                    "Copy Booking ID",
                  ),
                ],
              ),
            ),

            ////////////////////////////////////////////////////
            /// DELETE

            const PopupMenuDivider(),

            const PopupMenuItem(

              value: "delete",

              child: Row(

                children: [

                  Icon(
                    Icons.delete,
                    color: Colors.red,
                    size: 18,
                  ),

                  SizedBox(width: 12),

                  Text(

                    "Delete",

                    style: TextStyle(
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ],

          //////////////////////////////////////////////////////
          /// BUTTON

          child: Container(

            padding:
                const EdgeInsets.all(
              8,
            ),

            decoration: BoxDecoration(

              color:
                  Colors.grey.shade100,

              borderRadius:
                  BorderRadius.circular(
                12,
              ),
            ),

            child: const Icon(
              Icons.more_vert,
              size: 18,
            ),
          ),
        ),
      ],
    );
  }

  ////////////////////////////////////////////////////////////
  /// ICON BUTTON

  Widget _icon(

    BuildContext context, {

    required String tooltip,

    required IconData icon,

    required Color color,

    required VoidCallback onTap,
  }) {

    return Tooltip(

      message: tooltip,

      child: InkWell(

        onTap: onTap,

        borderRadius:
            BorderRadius.circular(
          10,
        ),

        child: Container(

          margin:
              const EdgeInsets.only(
            right: 8,
          ),

          padding:
              const EdgeInsets.all(
            8,
          ),

          decoration: BoxDecoration(

            color:
                color.withOpacity(
              0.12,
            ),

            borderRadius:
                BorderRadius.circular(
              10,
            ),
          ),

          child: Icon(

            icon,

            color: color,

            size: 18,
          ),
        ),
      ),
    );
  }
}