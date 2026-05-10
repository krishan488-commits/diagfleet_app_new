import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingActivityLog
    extends StatelessWidget {

  final List<BookingActivity>
      activities;

  const BookingActivityLog({

    super.key,

    required this.activities,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        border: Border.all(
          color:
              Colors.grey.shade200,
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

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          //////////////////////////////////////////////////////
          /// HEADER

          Row(

            children: [

              const Expanded(

                child: Text(

                  "Activity Log",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              Container(

                padding:
                    const EdgeInsets
                        .symmetric(

                  horizontal: 12,

                  vertical: 6,
                ),

                decoration:
                    BoxDecoration(

                  color:
                      Colors.orange
                          .shade50,

                  borderRadius:
                      BorderRadius
                          .circular(
                    30,
                  ),
                ),

                child: Text(

                  "${activities.length} Activities",

                  style: TextStyle(

                    color:
                        Colors.orange
                            .shade700,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// EMPTY

          if (activities.isEmpty)

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                30,
              ),

              alignment:
                  Alignment.center,

              child: Column(

                children: [

                  Icon(

                    Icons.history,

                    size: 56,

                    color:
                        Colors.grey
                            .shade400,
                  ),

                  const SizedBox(
                      height: 14),

                  Text(

                    "No activity available",

                    style: TextStyle(

                      color: Colors
                          .grey
                          .shade600,
                    ),
                  ),
                ],
              ),
            ),

          //////////////////////////////////////////////////////
          /// ACTIVITIES

          ...List.generate(

            activities.length,

            (index) {

              final item =
                  activities[index];

              final isLast =
                  index ==
                      activities
                              .length -
                          1;

              return _activity(
                item,
                isLast,
              );
            },
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// ACTIVITY ITEM

  Widget _activity(
    BookingActivity item,
    bool isLast,
  ) {

    return Row(

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        //////////////////////////////////////////////////////
        /// LEFT

        Column(

          children: [

            ////////////////////////////////////////////////////
            /// ICON

            Container(

              width: 42,
              height: 42,

              decoration: BoxDecoration(

                color:
                    item.color
                        .withOpacity(0.1),

                shape: BoxShape.circle,
              ),

              child: Icon(

                item.icon,

                color: item.color,

                size: 20,
              ),
            ),

            ////////////////////////////////////////////////////
            /// LINE

            if (!isLast)

              Container(

                width: 2,

                height: 60,

                color:
                    Colors.grey
                        .shade300,
              ),
          ],
        ),

        const SizedBox(width: 16),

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

                  item.title,

                  style: const TextStyle(

                    fontSize: 15,

                    fontWeight:
                        FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 6),

                //////////////////////////////////////////////////
                /// DESCRIPTION

                Text(

                  item.description,

                  style: TextStyle(

                    fontSize: 14,

                    height: 1.5,

                    color: Colors
                        .grey.shade700,
                  ),
                ),

                const SizedBox(height: 8),

                //////////////////////////////////////////////////
                /// FOOTER

                Row(

                  children: [

                    Text(

                      item.createdBy,

                      style: TextStyle(

                        fontSize: 12,

                        fontWeight:
                            FontWeight
                                .w600,

                        color: Colors
                            .grey
                            .shade700,
                      ),
                    ),

                    const SizedBox(
                        width: 10),

                    Container(

                      width: 4,
                      height: 4,

                      decoration:
                          BoxDecoration(

                        color: Colors
                            .grey
                            .shade400,

                        shape:
                            BoxShape.circle,
                      ),
                    ),

                    const SizedBox(
                        width: 10),

                    Text(

                      DateFormat(

                        "dd MMM yyyy, hh:mm a",
                      ).format(
                        item.createdAt,
                      ),

                      style: TextStyle(

                        fontSize: 12,

                        color: Colors
                            .grey
                            .shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL

class BookingActivity {

  final String title;

  final String description;

  final String createdBy;

  final DateTime createdAt;

  final IconData icon;

  final Color color;

  BookingActivity({

    required this.title,

    required this.description,

    required this.createdBy,

    required this.createdAt,

    required this.icon,

    required this.color,
  });
}