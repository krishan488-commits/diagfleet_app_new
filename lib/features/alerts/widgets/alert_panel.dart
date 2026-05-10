import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AlertPanel extends StatelessWidget {
  const AlertPanel({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore.instance
            .collection('alerts')
            .orderBy(
              'createdAt',
              descending: true,
            )
            .limit(10)
            .snapshots(),

        builder: (context, snap) {

          //////////////////////////////////////////////////////
          /// LOADING

          if (snap.connectionState ==
              ConnectionState.waiting) {

            return const SizedBox(
              height: 130,

              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          //////////////////////////////////////////////////////
          /// ERROR

          if (snap.hasError) {

            return SizedBox(
              height: 130,

              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  const Icon(
                    Icons.error_outline,
                    size: 40,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Failed to load alerts",
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    snap.error.toString(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            );
          }

          //////////////////////////////////////////////////////
          /// EMPTY

          if (!snap.hasData ||
              snap.data!.docs.isEmpty) {

            return SizedBox(
              height: 140,

              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),

                    child: Icon(
                      Icons.notifications_none,
                      size: 34,
                      color: Colors.grey.shade500,
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    "No Active Alerts",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "System alerts and warnings will appear here",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            );
          }

          //////////////////////////////////////////////////////
          /// DATA

          final alerts = snap.data!.docs;

          return Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              //////////////////////////////////////////////////
              /// HEADER

              Row(
                children: [

                  Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius:
                          BorderRadius.circular(12),
                    ),

                    child: Icon(
                      Icons.notifications_active,
                      color: Colors.red.shade600,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Text(
                      "Live System Alerts",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius:
                          BorderRadius.circular(30),
                    ),

                    child: Text(
                      "${alerts.length}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              //////////////////////////////////////////////////
              /// ALERT LIST

              ...alerts.map((doc) {

                final a =
                    doc.data()
                        as Map<String, dynamic>;

                final type =
                    (a['type'] ?? '')
                        .toString();

                final message =
                    (a['message'] ?? '')
                        .toString();

                final status =
                    (a['status'] ?? 'ACTIVE')
                        .toString();

                Timestamp? createdAt =
                    a['createdAt'];

                final time =
                    createdAt != null
                        ? createdAt
                            .toDate()
                            .toString()
                        : '';

                return Container(

                  margin:
                      const EdgeInsets.only(
                    bottom: 14,
                  ),

                  padding:
                      const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: _getBackground(type),

                    borderRadius:
                        BorderRadius.circular(16),

                    border: Border.all(
                      color: _getBorder(type),
                    ),
                  ),

                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      //////////////////////////////////////////////////
                      /// ICON

                      Container(
                        padding:
                            const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(
                                  14),
                        ),

                        child: Icon(
                          _getIcon(type),
                          color: _getIconColor(type),
                        ),
                      ),

                      const SizedBox(width: 14),

                      //////////////////////////////////////////////////
                      /// TEXT

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            Text(
                              message,
                              style:
                                  const TextStyle(
                                fontSize: 15,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Wrap(
                              spacing: 8,
                              runSpacing: 8,

                              children: [

                                _badge(
                                  type,
                                  _getIconColor(
                                      type),
                                ),

                                _badge(
                                  status,
                                  Colors.black87,
                                ),
                              ],
                            ),

                            if (time.isNotEmpty)
                              Padding(
                                padding:
                                    const EdgeInsets
                                        .only(top: 8),

                                child: Text(
                                  time,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors
                                        .grey.shade600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),

                      //////////////////////////////////////////////////
                      /// ACTION

                      PopupMenuButton(
                        itemBuilder: (_) => [

                          const PopupMenuItem(
                            value: "resolve",
                            child: Text(
                                "Mark Resolved"),
                          ),

                          const PopupMenuItem(
                            value: "delete",
                            child:
                                Text("Delete"),
                          ),
                        ],

                        onSelected: (value) async {

                          if (value ==
                              "delete") {

                            await doc.reference
                                .delete();
                          }

                          if (value ==
                              "resolve") {

                            await doc.reference
                                .update({
                              "status":
                                  "RESOLVED",
                            });
                          }
                        },
                      ),
                    ],
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// BADGE

  Widget _badge(
    String text,
    Color color,
  ) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),

      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius:
            BorderRadius.circular(30),
      ),

      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// ICON

  IconData _getIcon(String type) {

    switch (type) {

      case "DELAY":
        return Icons.warning_amber_rounded;

      case "LAB_LOW":
        return Icons.trending_down;

      case "PAYMENT":
        return Icons.currency_rupee;

      case "RUNNER":
        return Icons.delivery_dining;

      default:
        return Icons.notifications;
    }
  }

  ////////////////////////////////////////////////////////////
  /// ICON COLOR

  Color _getIconColor(String type) {

    switch (type) {

      case "DELAY":
        return Colors.red;

      case "LAB_LOW":
        return Colors.orange;

      case "PAYMENT":
        return Colors.green;

      case "RUNNER":
        return Colors.blue;

      default:
        return Colors.grey;
    }
  }

  ////////////////////////////////////////////////////////////
  /// BG

  Color _getBackground(String type) {

    switch (type) {

      case "DELAY":
        return Colors.red.shade50;

      case "LAB_LOW":
        return Colors.orange.shade50;

      case "PAYMENT":
        return Colors.green.shade50;

      case "RUNNER":
        return Colors.blue.shade50;

      default:
        return Colors.grey.shade100;
    }
  }

  ////////////////////////////////////////////////////////////
  /// BORDER

  Color _getBorder(String type) {

    switch (type) {

      case "DELAY":
        return Colors.red.shade200;

      case "LAB_LOW":
        return Colors.orange.shade200;

      case "PAYMENT":
        return Colors.green.shade200;

      case "RUNNER":
        return Colors.blue.shade200;

      default:
        return Colors.grey.shade300;
    }
  }
}