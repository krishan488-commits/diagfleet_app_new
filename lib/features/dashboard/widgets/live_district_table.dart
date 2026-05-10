import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class LiveDistrictTable extends StatelessWidget {

  const LiveDistrictTable({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        boxShadow: const [

          BoxShadow(
            blurRadius: 10,
            color: Colors.black12,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          const Text(
            "Live District Performance",

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          StreamBuilder<QuerySnapshot>(

            stream: FirebaseFirestore
                .instance
                .collection('districts')
                .snapshots(),

            builder: (context, snapshot) {

              if (!snapshot.hasData) {

                return const Center(
                  child:
                      CircularProgressIndicator(),
                );
              }

              final docs =
                  snapshot.data!.docs;

              return SingleChildScrollView(
                scrollDirection:
                    Axis.horizontal,

                child: DataTable(

                  columns: const [

                    DataColumn(
                      label: Text("District"),
                    ),

                    DataColumn(
                      label: Text("Bookings"),
                    ),

                    DataColumn(
                      label: Text("Revenue"),
                    ),

                    DataColumn(
                      label: Text("Growth"),
                    ),

                    DataColumn(
                      label: Text("Status"),
                    ),
                  ],

                  rows: docs.map((doc) {

                    final data =
                        doc.data()
                            as Map<String, dynamic>;

                    final growth =
                        data['growth'] ?? 0;

                    Color color =
                        Colors.orange;

                    if (growth > 15) {
                      color = Colors.green;
                    } else if (growth < 0) {
                      color = Colors.red;
                    }

                    return DataRow(

                      cells: [

                        DataCell(
                          Text(
                            data['name']
                                    ?.toString() ??
                                '',
                          ),
                        ),

                        DataCell(
                          Text(
                            "${data['bookings'] ?? 0}",
                          ),
                        ),

                        DataCell(
                          Text(
                            "₹${data['revenue'] ?? 0}",
                          ),
                        ),

                        DataCell(
                          Text(
                            "${data['growth']}%",
                          ),
                        ),

                        DataCell(

                          Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),

                            decoration:
                                BoxDecoration(
                              color: color
                                  .withOpacity(.12),

                              borderRadius:
                                  BorderRadius.circular(
                                      20),
                            ),

                            child: Text(

                              growth > 15
                                  ? "Excellent"
                                  : growth > 5
                                      ? "Good"
                                      : "Low",

                              style: TextStyle(
                                color: color,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}