import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DistrictView extends StatefulWidget {
  const DistrictView({super.key});

  @override
  State<DistrictView> createState() =>
      _DistrictDashboardState();
}

class _DistrictDashboardState
    extends State<DistrictView> {

  ////////////////////////////////////////////////////////////
  /// FIREBASE

  final bookings =
      FirebaseFirestore.instance
          .collection("bookings");

  ////////////////////////////////////////////////////////////
  /// STATE

  String district = "";

  bool loading = true;

  String selectedMenu = "Dashboard";

  ////////////////////////////////////////////////////////////
  /// MOBILE

  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width <
      800;

  ////////////////////////////////////////////////////////////

  @override
  void initState() {
    super.initState();

    loadDistrict();
  }

  ////////////////////////////////////////////////////////////
  /// LOAD DISTRICT

  Future loadDistrict() async {

    final uid =
        FirebaseAuth.instance.currentUser!.uid;

    final doc =
        await FirebaseFirestore.instance
            .collection("users")
            .doc(uid)
            .get();

    final data = doc.data();

    setState(() {

      district =
          data?['district'] ?? "";

      loading = false;
    });
  }

  ////////////////////////////////////////////////////////////
  /// ASSIGN BOOKING

  Future assignBooking(String id) async {

    await bookings.doc(id).update({
      "status": "assigned",
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text("Assigned"),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// DASHBOARD

  Widget dashboard() {

    return SingleChildScrollView(

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          //////////////////////////////////////////////////////
          /// HEADER

          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

            children: [

              Text(
                "District Dashboard ($district)",

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                          12),
                ),

                child: Row(
                  children: const [

                    Icon(
                      Icons.location_city,
                      size: 18,
                    ),

                    SizedBox(width: 8),

                    Text(
                      "District Control",
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// KPI

          StreamBuilder<QuerySnapshot>(

            stream: bookings
                .where(
                  "district",
                  isEqualTo: district,
                )
                .snapshots(),

            builder: (context, snap) {

              if (!snap.hasData) {

                return const Center(
                  child:
                      CircularProgressIndicator(),
                );
              }

              final docs =
                  snap.data!.docs;

              int total = docs.length;

              int pending = docs
                  .where((d) =>
                      d['status'] ==
                      "pending")
                  .length;

              int collected = docs
                  .where((d) =>
                      d['status'] ==
                      "collected")
                  .length;

              return GridView.count(

                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                crossAxisCount: 4,

                crossAxisSpacing: 16,
                mainAxisSpacing: 16,

                childAspectRatio: 2.5,

                children: [

                  modernKpi(
                    "Bookings",
                    "$total",
                    Icons.book_online,
                    Colors.blue,
                  ),

                  modernKpi(
                    "Pending",
                    "$pending",
                    Icons.pending_actions,
                    Colors.orange,
                  ),

                  modernKpi(
                    "Collected",
                    "$collected",
                    Icons.science,
                    Colors.green,
                  ),

                  modernKpi(
                    "Phlebos",
                    "28",
                    Icons.people,
                    Colors.purple,
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// LIVE + ALERTS

          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              //////////////////////////////////////////////////
              /// LIVE OPS

              Expanded(
                flex: 2,

                child: Container(
                  padding:
                      const EdgeInsets.all(
                          20),

                  decoration:
                      modernDecoration(),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(
                        "Live Operations",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      liveTile(
                        Icons.science,
                        "Sample Collected",
                        "Runner R-12",
                        Colors.green,
                      ),

                      liveTile(
                        Icons.local_shipping,
                        "Pickup Assigned",
                        "Karnal Route",
                        Colors.blue,
                      ),

                      liveTile(
                        Icons.upload_file,
                        "Report Uploaded",
                        "City Lab",
                        Colors.orange,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 20),

              //////////////////////////////////////////////////
              /// ALERTS

              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.all(
                          20),

                  decoration:
                      modernDecoration(),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(
                        "District Alerts",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      alertTile(
                        "Runner Delay",
                        "Sector 12",
                        Colors.red,
                      ),

                      alertTile(
                        "Low Collection",
                        "Nilokheri",
                        Colors.orange,
                      ),

                      alertTile(
                        "Pending Reports",
                        "12 Reports",
                        Colors.amber,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// BOOKINGS TABLE

          Container(
            padding:
                const EdgeInsets.all(20),

            decoration:
                modernDecoration(),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Text(
                  "District Bookings",

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                StreamBuilder<QuerySnapshot>(

                  stream: bookings
                      .where(
                        "district",
                        isEqualTo:
                            district,
                      )
                      .orderBy(
                        "createdAt",
                        descending: true,
                      )
                      .snapshots(),

                  builder:
                      (context, snap) {

                    if (!snap.hasData) {

                      return const Center(
                        child:
                            CircularProgressIndicator(),
                      );
                    }

                    final docs =
                        snap.data!.docs;

                    return ListView.builder(

                      shrinkWrap: true,

                      physics:
                          const NeverScrollableScrollPhysics(),

                      itemCount:
                          docs.length,

                      itemBuilder:
                          (context,
                              index) {

                        final b =
                            docs[index];

                        final data =
                            b.data()
                                as Map<
                                    String,
                                    dynamic>;

                        return Container(

                          margin:
                              const EdgeInsets.only(
                            bottom: 14,
                          ),

                          padding:
                              const EdgeInsets.all(
                                  16),

                          decoration:
                              BoxDecoration(
                            color: Colors
                                .grey[100],

                            borderRadius:
                                BorderRadius.circular(
                                    14),
                          ),

                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,

                            children: [

                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  Text(
                                    data['patientName'] ??
                                        "No Name",

                                    style:
                                        const TextStyle(
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                          4),

                                  Text(
                                    "Status: ${data['status']}",
                                  ),
                                ],
                              ),

                              Row(
                                children: [

                                  ElevatedButton(
                                    onPressed:
                                        () =>
                                            assignBooking(
                                      b.id,
                                    ),

                                    child:
                                        const Text(
                                      "Assign",
                                    ),
                                  ),

                                  const SizedBox(
                                      width:
                                          10),

                                  IconButton(
                                    icon:
                                        const Icon(
                                      Icons
                                          .delete,
                                      color: Colors
                                          .red,
                                    ),

                                    onPressed:
                                        () async {

                                      await bookings
                                          .doc(
                                              b.id)
                                          .delete();
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// SCREEN ROUTING

  Widget getScreen() {

    switch (selectedMenu) {

      case "Dashboard":
        return dashboard();

      case "Bookings":
        return dashboard();

      case "Phlebo":
        return dashboard();

      case "Runner":
        return dashboard();

      default:
        return const Center(
          child: Text("Coming Soon"),
        );
    }
  }

  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    if (loading) {

      return const Scaffold(
        body: Center(
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(

      backgroundColor:
          const Color(0xfff5f7fb),

      ////////////////////////////////////////////////////////
      /// APPBAR

      appBar: AppBar(
        title:
            const Text("District Dashboard"),
      ),

      ////////////////////////////////////////////////////////
      /// BODY

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: getScreen(),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODERN KPI

Widget modernKpi(
  String title,
  String value,
  IconData icon,
  Color color,
) {

  return Container(
    padding: const EdgeInsets.all(18),

    decoration:
        modernDecoration(),

    child: Row(
      children: [

        CircleAvatar(
          radius: 24,

          backgroundColor:
              color.withOpacity(.12),

          child: Icon(
            icon,
            color: color,
          ),
        ),

        const SizedBox(width: 16),

        Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Text(
              title,

              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              value,

              style: const TextStyle(
                fontSize: 26,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

////////////////////////////////////////////////////////////
/// LIVE TILE

Widget liveTile(
  IconData icon,
  String title,
  String subtitle,
  Color color,
) {

  return ListTile(
    contentPadding:
        EdgeInsets.zero,

    leading: CircleAvatar(
      backgroundColor:
          color.withOpacity(.12),

      child: Icon(
        icon,
        color: color,
      ),
    ),

    title: Text(title),

    subtitle: Text(subtitle),
  );
}

////////////////////////////////////////////////////////////
/// ALERT TILE

Widget alertTile(
  String title,
  String subtitle,
  Color color,
) {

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

        Icon(
          Icons.warning_amber,
          color: color,
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              Text(
                title,

                style:
                    const TextStyle(
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              Text(subtitle),
            ],
          ),
        ),
      ],
    ),
  );
}

////////////////////////////////////////////////////////////
/// MODERN BOX

BoxDecoration modernDecoration() {

  return BoxDecoration(
    color: Colors.white,

    borderRadius:
        BorderRadius.circular(
            20),

    boxShadow: const [

      BoxShadow(
        blurRadius: 10,
        color: Colors.black12,
        offset: Offset(0, 4),
      ),
    ],
  );
}