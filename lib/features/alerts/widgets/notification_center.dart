import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationCenter extends StatelessWidget {
  const NotificationCenter({super.key});

  @override
  Widget build(BuildContext context) {

    return Drawer(

      width: 420,

      child: SafeArea(

        child: Column(
          children: [

            ////////////////////////////////////////////////////
            /// HEADER

            Container(
              padding: const EdgeInsets.all(20),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  const Text(
                    "Notifications",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  IconButton(
                    icon: const Icon(Icons.close),

                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            ////////////////////////////////////////////////////
            /// LIST

            Expanded(
              child:
                  StreamBuilder<QuerySnapshot>(

                stream: FirebaseFirestore.instance
                    .collection('alerts')
                    .orderBy(
                      'createdAt',
                      descending: true,
                    )
                    .snapshots(),

                builder: (context, snap) {

                  //////////////////////////////////////////////////
                  /// LOADING

                  if (!snap.hasData) {

                    return const Center(
                      child:
                          CircularProgressIndicator(),
                    );
                  }

                  //////////////////////////////////////////////////
                  /// EMPTY

                  if (snap.data!.docs.isEmpty) {

                    return const Center(
                      child: Text(
                        "No notifications",
                      ),
                    );
                  }

                  final docs = snap.data!.docs;

                  //////////////////////////////////////////////////
                  /// LIST

                  return ListView.builder(

                    itemCount: docs.length,

                    itemBuilder: (context, index) {

                      final data =
                          docs[index].data()
                              as Map<String,
                                  dynamic>;

                      final type =
                          data['type'] ?? '';

                      final message =
                          data['message'] ?? '';

                      return ListTile(

                        leading: CircleAvatar(
                          backgroundColor:
                              _getColor(type),

                          child: Icon(
                            _getIcon(type),
                            color: Colors.white,
                          ),
                        ),

                        title: Text(
                          message,
                        ),

                        subtitle: Text(type),

                        trailing: PopupMenuButton(

                          itemBuilder: (_) => [

                            const PopupMenuItem(
                              value: "delete",
                              child: Text(
                                  "Delete"),
                            ),
                          ],

                          onSelected: (v) async {

                            if (v == "delete") {

                              await docs[index]
                                  .reference
                                  .delete();
                            }
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// COLOR

  Color _getColor(String type) {

    switch (type) {

      case "DELAY":
        return Colors.red;

      case "LAB_LOW":
        return Colors.orange;

      case "PAYMENT":
        return Colors.green;

      default:
        return Colors.blueGrey;
    }
  }

  ////////////////////////////////////////////////////////////
  /// ICON

  IconData _getIcon(String type) {

    switch (type) {

      case "DELAY":
        return Icons.warning;

      case "LAB_LOW":
        return Icons.trending_down;

      case "PAYMENT":
        return Icons.currency_rupee;

      default:
        return Icons.notifications;
    }
  }
}