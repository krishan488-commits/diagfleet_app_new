import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class LiveLogisticsPanel
    extends StatelessWidget {

  const LiveLogisticsPanel({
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
            "Live Logistics",

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          StreamBuilder<QuerySnapshot>(

            stream: FirebaseFirestore
                .instance
                .collection('logistics')
                .orderBy(
                  'createdAt',
                  descending: true,
                )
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

              return Column(

                children: docs.map((doc) {

                  final data =
                      doc.data()
                          as Map<String, dynamic>;

                  final status =
                      data['status']
                          ?.toString() ??
                          '';

                  Color color =
                      Colors.orange;

                  if (status ==
                      "Delivered") {

                    color = Colors.green;

                  } else if (status ==
                      "Delayed") {

                    color = Colors.red;

                  } else if (status ==
                      "In Transit") {

                    color = Colors.blue;
                  }

                  return Container(
                    margin:
                        const EdgeInsets.only(
                      bottom: 14,
                    ),

                    padding:
                        const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color:
                          color.withOpacity(.08),

                      borderRadius:
                          BorderRadius.circular(
                              14),
                    ),

                    child: Row(
                      children: [

                        CircleAvatar(
                          backgroundColor:
                              color.withOpacity(
                                  .12),

                          child: Icon(
                            Icons.local_shipping,
                            color: color,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(
                                data['route']
                                        ?.toString() ??
                                    '',

                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 4),

                              Text(status),
                            ],
                          ),
                        ),

                        Text(
                          data['eta']
                                  ?.toString() ??
                              '',

                          style: TextStyle(
                            color: color,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}