import 'package:flutter/material.dart';

import '../controller/booking_controller.dart';

class BookingBulkActions
    extends StatelessWidget {

  final BookingController controller;

  const BookingBulkActions({

    super.key,

    required this.controller,
  });

  @override
  Widget build(BuildContext context) {

    //////////////////////////////////////////////////////////
    /// HIDE IF EMPTY

    if (controller
        .selectedBookingIds
        .isEmpty) {

      return const SizedBox();
    }

    return Container(

      margin:
          const EdgeInsets.only(
        bottom: 18,
      ),

      padding:
          const EdgeInsets.symmetric(

        horizontal: 18,

        vertical: 14,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        border: Border.all(
          color:
              Colors.blue.shade100,
        ),

        boxShadow: [

          BoxShadow(

            color: Colors.black
                .withOpacity(0.03),

            blurRadius: 10,

            offset:
                const Offset(0, 4),
          ),
        ],
      ),

      child: Row(

        children: [

          //////////////////////////////////////////////////////
          /// COUNT

          Container(

            padding:
                const EdgeInsets.symmetric(

              horizontal: 14,

              vertical: 10,
            ),

            decoration: BoxDecoration(

              color:
                  Colors.blue.shade50,

              borderRadius:
                  BorderRadius.circular(
                12,
              ),
            ),

            child: Text(

              "${controller.selectedBookingIds.length} Selected",

              style: TextStyle(

                color:
                    Colors.blue.shade700,

                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          const Spacer(),

          //////////////////////////////////////////////////////
          /// EXPORT

          _action(

            label: "Export",

            icon: Icons.download,

            color: Colors.green,

            onTap: () {},
          ),

          const SizedBox(width: 12),

          //////////////////////////////////////////////////////
          /// MARK COMPLETED

          _action(

            label: "Complete",

            icon:
                Icons.check_circle,

            color: Colors.blue,

            onTap: () {},
          ),

          const SizedBox(width: 12),

          //////////////////////////////////////////////////////
          /// DELETE

          _action(

            label: "Delete",

            icon: Icons.delete,

            color: Colors.red,

            onTap: () async {

              final confirm =
                  await showDialog<bool>(

                context: context,

                builder: (_) {

                  return AlertDialog(

                    title: const Text(
                      "Delete Bookings",
                    ),

                    content:
                        const Text(
                      "Are you sure you want to delete selected bookings?",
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

              if (confirm == true) {

                await controller
                    .bulkDelete();
              }
            },
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// ACTION BUTTON

  Widget _action({

    required String label,

    required IconData icon,

    required Color color,

    required VoidCallback onTap,
  }) {

    return InkWell(

      borderRadius:
          BorderRadius.circular(
        12,
      ),

      onTap: onTap,

      child: Container(

        padding:
            const EdgeInsets.symmetric(

          horizontal: 16,

          vertical: 12,
        ),

        decoration: BoxDecoration(

          color:
              color.withOpacity(
            0.08,
          ),

          borderRadius:
              BorderRadius.circular(
            12,
          ),
        ),

        child: Row(

          children: [

            Icon(
              icon,
              size: 18,
              color: color,
            ),

            const SizedBox(width: 8),

            Text(

              label,

              style: TextStyle(

                color: color,

                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}