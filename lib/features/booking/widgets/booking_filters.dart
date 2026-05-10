import 'package:flutter/material.dart';

import '../controller/booking_controller.dart';

class BookingFilters
    extends StatelessWidget {

  final BookingController controller;

  const BookingFilters({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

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

          //////////////////////////////////////////////////////
          /// TITLE

          Row(

            children: [

              Icon(
                Icons.filter_alt,
                color:
                    Colors.blue.shade700,
              ),

              const SizedBox(width: 10),

              const Text(

                "Booking Filters",

                style: TextStyle(

                  fontSize: 18,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const Spacer(),

              //////////////////////////////////////////////////
              /// CLEAR FILTERS

              TextButton.icon(

                onPressed: () {

                  controller
                      .clearFilters();
                },

                icon: const Icon(
                  Icons.refresh,
                ),

                label: const Text(
                  "Reset",
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          //////////////////////////////////////////////////////
          /// FILTER ROW

          Wrap(

            spacing: 16,

            runSpacing: 16,

            children: [

              //////////////////////////////////////////////////
              /// SEARCH

              SizedBox(

                width: 260,

                child: TextFormField(

                  initialValue:
                      controller.search,

                  decoration:
                      InputDecoration(

                    hintText:
                        "Search booking, patient, mobile",

                    prefixIcon:
                        const Icon(
                      Icons.search,
                    ),

                    filled: true,

                    fillColor:
                        Colors.grey.shade50,

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),

                  onChanged:
                      controller
                          .setSearch,
                ),
              ),

              //////////////////////////////////////////////////
              /// STATUS

              _dropdown(

                width: 190,

                value:
                    controller.status,

                hint: "Status",

                items: const [

                  "pending",

                  "confirmed",

                  "phleboAssigned",

                  "sampleCollected",

                  "inTransit",

                  "labReceived",

                  "processing",

                  "completed",

                  "cancelled",
                ],

                onChanged:
                    controller
                        .setStatus,
              ),

              //////////////////////////////////////////////////
              /// VILLAGE

              SizedBox(

                width: 180,

                child: TextFormField(

                  initialValue:
                      controller
                          .village,

                  decoration:
                      InputDecoration(

                    hintText:
                        "Village",

                    prefixIcon:
                        const Icon(
                      Icons.location_on,
                    ),

                    filled: true,

                    fillColor:
                        Colors.grey.shade50,

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),

                  onChanged:
                      controller
                          .setVillage,
                ),
              ),

              //////////////////////////////////////////////////
              /// PHLEBO

              SizedBox(

                width: 180,

                child: TextFormField(

                  initialValue:
                      controller
                          .phleboId,

                  decoration:
                      InputDecoration(

                    hintText:
                        "Phlebo ID",

                    prefixIcon:
                        const Icon(
                      Icons.bloodtype,
                    ),

                    filled: true,

                    fillColor:
                        Colors.grey.shade50,

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),

                  onChanged:
                      controller
                          .setPhlebo,
                ),
              ),

              //////////////////////////////////////////////////
              /// RUNNER

              SizedBox(

                width: 180,

                child: TextFormField(

                  initialValue:
                      controller
                          .runnerId,

                  decoration:
                      InputDecoration(

                    hintText:
                        "Runner ID",

                    prefixIcon:
                        const Icon(
                      Icons.delivery_dining,
                    ),

                    filled: true,

                    fillColor:
                        Colors.grey.shade50,

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),

                  onChanged:
                      controller
                          .setRunner,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// DROPDOWN

  Widget _dropdown({

    required double width,

    required String value,

    required String hint,

    required List<String> items,

    required Function(String)
        onChanged,
  }) {

    return SizedBox(

      width: width,

      child: DropdownButtonFormField<
          String>(

        value:
            value.isEmpty
                ? null
                : value,

        decoration:
            InputDecoration(

          filled: true,

          fillColor:
              Colors.grey.shade50,

          border:
              OutlineInputBorder(

            borderRadius:
                BorderRadius.circular(
              12,
            ),

            borderSide:
                BorderSide.none,
          ),
        ),

        hint: Text(hint),

        items: items.map((e) {

          return DropdownMenuItem(

            value: e,

            child: Text(e),
          );
        }).toList(),

        onChanged: (v) {

          if (v != null) {

            onChanged(v);
          }
        },
      ),
    );
  }
}