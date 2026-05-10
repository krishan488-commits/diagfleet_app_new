import 'package:flutter/material.dart';

class BookingSuccessScreen
    extends StatelessWidget {

  final String bookingId;

  const BookingSuccessScreen({

    super.key,

    required this.bookingId,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey.shade100,

      body: Center(

        child: Container(

          width: 520,

          margin:
              const EdgeInsets.all(
            24,
          ),

          padding:
              const EdgeInsets.all(
            32,
          ),

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius:
                BorderRadius.circular(
              24,
            ),

            boxShadow: [

              BoxShadow(

                color: Colors.black
                    .withOpacity(
                  0.05,
                ),

                blurRadius: 18,

                offset:
                    const Offset(
                  0,
                  8,
                ),
              ),
            ],
          ),

          child: Column(

            mainAxisSize:
                MainAxisSize.min,

            children: [

              //////////////////////////////////////////////////
              /// SUCCESS ICON

              Container(

                width: 120,
                height: 120,

                decoration: BoxDecoration(

                  color:
                      Colors.green
                          .shade50,

                  shape:
                      BoxShape.circle,
                ),

                child: Icon(

                  Icons.check_circle,

                  size: 72,

                  color:
                      Colors.green
                          .shade600,
                ),
              ),

              const SizedBox(height: 28),

              //////////////////////////////////////////////////
              /// TITLE

              const Text(

                "Booking Created Successfully",

                textAlign:
                    TextAlign.center,

                style: TextStyle(

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              //////////////////////////////////////////////////
              /// SUBTITLE

              Text(

                "Your booking has been successfully created and assigned into the DiagFleet workflow system.",

                textAlign:
                    TextAlign.center,

                style: TextStyle(

                  fontSize: 15,

                  height: 1.6,

                  color:
                      Colors.grey
                          .shade700,
                ),
              ),

              const SizedBox(height: 28),

              //////////////////////////////////////////////////
              /// BOOKING ID

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets
                        .all(18),

                decoration:
                    BoxDecoration(

                  color:
                      Colors.blue
                          .shade50,

                  borderRadius:
                      BorderRadius
                          .circular(
                    18,
                  ),
                ),

                child: Column(

                  children: [

                    Text(

                      "Booking ID",

                      style: TextStyle(

                        color: Colors
                            .grey
                            .shade700,
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    SelectableText(

                      bookingId,

                      style: const TextStyle(

                        fontSize: 24,

                        fontWeight:
                            FontWeight
                                .bold,

                        letterSpacing:
                            1.2,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              //////////////////////////////////////////////////
              /// ACTIONS

              Row(

                children: [

                  //////////////////////////////////////////////////
                  /// DASHBOARD

                  Expanded(

                    child:
                        OutlinedButton
                            .icon(

                      style:
                          OutlinedButton
                              .styleFrom(

                        padding:
                            const EdgeInsets
                                .symmetric(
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

                      onPressed: () {

                        Navigator.pushNamedAndRemoveUntil(

                          context,

                          "/booking",

                          (_) => false,
                        );
                      },

                      icon: const Icon(
                        Icons.dashboard,
                      ),

                      label: const Text(
                        "Dashboard",
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  //////////////////////////////////////////////////
                  /// VIEW BOOKING

                  Expanded(

                    child:
                        ElevatedButton
                            .icon(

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

                      onPressed: () {

                        Navigator.pushNamed(

                          context,

                          "/booking_details",

                          arguments:
                              bookingId,
                        );
                      },

                      icon: const Icon(
                        Icons.visibility,
                      ),

                      label: const Text(
                        "View Booking",
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              //////////////////////////////////////////////////
              /// CREATE NEW

              TextButton.icon(

                onPressed: () {

                  Navigator.pushReplacementNamed(

                    context,

                    "/create_booking",
                  );
                },

                icon: const Icon(
                  Icons.add,
                ),

                label: const Text(
                  "Create Another Booking",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}