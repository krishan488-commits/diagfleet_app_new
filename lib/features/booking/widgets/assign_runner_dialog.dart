import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../controller/booking_controller.dart';
import '../models/booking_model.dart';

class AssignRunnerDialog
    extends StatefulWidget {

  final BookingModel booking;

  final BookingController controller;

  const AssignRunnerDialog({
    super.key,
    required this.booking,
    required this.controller,
  });

  @override
  State<AssignRunnerDialog>
      createState() =>
          _AssignRunnerDialogState();
}

class _AssignRunnerDialogState
    extends State<
        AssignRunnerDialog> {

  String selectedId = '';

  String selectedName = '';

  bool loading = false;

  ////////////////////////////////////////////////////////////
  /// ASSIGN

  Future<void> assign() async {

    if (selectedId.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
              Text("Select runner"),
        ),
      );

      return;
    }

    try {

      setState(() {
        loading = true;
      });

      await widget.controller
          .assignRunner(

        bookingId:
            widget.booking.id,

        runnerId: selectedId,

        runnerName:
            selectedName,
      );

      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Runner assigned successfully",
          ),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
              Text("Error: $e"),
        ),
      );

    } finally {

      if (mounted) {

        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Dialog(

      shape: RoundedRectangleBorder(

        borderRadius:
            BorderRadius.circular(
          20,
        ),
      ),

      child: Container(

        width: 450,

        padding:
            const EdgeInsets.all(24),

        child: Column(

          mainAxisSize:
              MainAxisSize.min,

          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            ////////////////////////////////////////////////////
            /// TITLE

            const Text(

              "Assign Runner",

              style: TextStyle(

                fontSize: 22,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(

              widget.booking
                  .patientName,

              style: TextStyle(
                color:
                    Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            ////////////////////////////////////////////////////
            /// LIST

            StreamBuilder<
                QuerySnapshot>(

              stream:
                  FirebaseFirestore
                      .instance
                      .collection(
                        "users",
                      )
                      .where(
                        "roleCode",
                        isEqualTo:
                            "RUN",
                      )
                      .where(
                        "isActive",
                        isEqualTo:
                            true,
                      )
                      .snapshots(),

              builder:
                  (context, snap) {

                //////////////////////////////////////////////////
                /// LOADING

                if (!snap.hasData) {

                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                final docs =
                    snap.data!.docs;

                //////////////////////////////////////////////////
                /// EMPTY

                if (docs.isEmpty) {

                  return Container(

                    padding:
                        const EdgeInsets
                            .all(20),

                    alignment:
                        Alignment.center,

                    child: const Text(
                      "No active runner found",
                    ),
                  );
                }

                //////////////////////////////////////////////////
                /// LIST

                return Container(

                  constraints:
                      const BoxConstraints(
                    maxHeight: 320,
                  ),

                  child: ListView.separated(

                    shrinkWrap: true,

                    itemCount:
                        docs.length,

                    separatorBuilder:
                        (_, __) {

                      return Divider(
                        color: Colors
                            .grey
                            .shade200,
                      );
                    },

                    itemBuilder:
                        (_, index) {

                      final data =
                          docs[index]
                                  .data()
                              as Map<
                                  String,
                                  dynamic>;

                      final uid =
                          docs[index].id;

                      final name =
                          data[
                                  "fullName"] ??
                              "Unknown";

                      final mobile =
                          data["mobile"] ??
                              "";

                      final isSelected =
                          selectedId ==
                              uid;

                      return InkWell(

                        borderRadius:
                            BorderRadius
                                .circular(
                          14,
                        ),

                        onTap: () {

                          setState(() {

                            selectedId =
                                uid;

                            selectedName =
                                name;
                          });
                        },

                        child: Container(

                          padding:
                              const EdgeInsets
                                  .all(14),

                          decoration:
                              BoxDecoration(

                            color: isSelected

                                ? Colors
                                    .orange
                                    .shade50

                                : Colors
                                    .transparent,

                            borderRadius:
                                BorderRadius
                                    .circular(
                              14,
                            ),

                            border:
                                Border.all(

                              color: isSelected

                                  ? Colors
                                      .orange

                                  : Colors
                                      .grey
                                      .shade200,
                            ),
                          ),

                          child: Row(

                            children: [

                              //////////////////////////////////////////////////
                              /// AVATAR

                              CircleAvatar(

                                backgroundColor:
                                    Colors.orange,

                                child: Text(

                                  name
                                      .toString()
                                      .substring(
                                        0,
                                        1,
                                      )
                                      .toUpperCase(),

                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.white,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                  width: 14),

                              //////////////////////////////////////////////////
                              /// INFO

                              Expanded(

                                child: Column(

                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [

                                    Text(

                                      name,

                                      style:
                                          const TextStyle(
                                        fontWeight:
                                            FontWeight
                                                .w700,
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                            4),

                                    Text(

                                      mobile,

                                      style:
                                          TextStyle(
                                        color: Colors
                                            .grey
                                            .shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              //////////////////////////////////////////////////
                              /// CHECK

                              if (isSelected)

                                const Icon(
                                  Icons
                                      .check_circle,
                                  color:
                                      Colors
                                          .orange,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            ////////////////////////////////////////////////////
            /// BUTTONS

            Row(

              mainAxisAlignment:
                  MainAxisAlignment.end,

              children: [

                //////////////////////////////////////////////////
                /// CANCEL

                TextButton(

                  onPressed: loading
                      ? null
                      : () {

                          Navigator.pop(
                            context,
                          );
                        },

                  child: const Text(
                    "Cancel",
                  ),
                ),

                const SizedBox(width: 12),

                //////////////////////////////////////////////////
                /// ASSIGN

                ElevatedButton.icon(

                  style:
                      ElevatedButton
                          .styleFrom(

                    backgroundColor:
                        Colors.orange,

                    foregroundColor:
                        Colors.white,

                    padding:
                        const EdgeInsets
                            .symmetric(

                      horizontal: 18,

                      vertical: 14,
                    ),
                  ),

                  onPressed:
                      loading
                          ? null
                          : assign,

                  icon: loading

                      ? const SizedBox(

                          width: 16,
                          height: 16,

                          child:
                              CircularProgressIndicator(
                            strokeWidth:
                                2,
                            color:
                                Colors.white,
                          ),
                        )

                      : const Icon(
                          Icons.delivery_dining,
                        ),

                  label: Text(

                    loading
                        ? "Assigning..."
                        : "Assign",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}