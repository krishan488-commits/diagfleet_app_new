import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'live_district_table.dart';
import 'live_logistics_panel.dart';

class StateHeadView extends StatefulWidget {

  const StateHeadView({
    super.key,
  });

  @override
  State<StateHeadView> createState() =>
      _StateHeadViewState();
}

class _StateHeadViewState
    extends State<StateHeadView> {

  ////////////////////////////////////////////////////////////
  /// LIVE KPI

  int totalBookings = 0;

  int pending = 0;

  double revenue = 0;

  int districts = 0;

  ////////////////////////////////////////////////////////////

  @override
  void initState() {
    super.initState();

    loadDashboard();
  }

  ////////////////////////////////////////////////////////////
  /// FIREBASE

  Future<void> loadDashboard() async {

    final bookingSnapshot =
        await FirebaseFirestore.instance
            .collection('bookings')
            .get();

    final districtSnapshot =
        await FirebaseFirestore.instance
            .collection('districts')
            .get();

    double totalRevenue = 0;

    int pendingCount = 0;

    for (var doc in bookingSnapshot.docs) {

      final data = doc.data();

      totalRevenue +=
          (data['amount'] ?? 0).toDouble();

      if (data['status'] == "Pending") {
        pendingCount++;
      }
    }

    setState(() {

      totalBookings =
          bookingSnapshot.docs.length;

      revenue = totalRevenue;

      pending = pendingCount;

      districts =
          districtSnapshot.docs.length;
    });
  }

  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    return Container(
      color: const Color(0xfff5f7fb),

      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            ////////////////////////////////////////////////////
            /// HEADER

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [

                const Text(
                  "State Operations Dashboard",

                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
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
                        Icons.calendar_today,
                        size: 18,
                      ),

                      SizedBox(width: 10),

                      Text("Today"),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            ////////////////////////////////////////////////////
            /// KPI

            GridView.count(
              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              crossAxisCount: 4,

              crossAxisSpacing: 16,
              mainAxisSpacing: 16,

              childAspectRatio: 2.5,

              children: [

                dashboardCard(
                  "Bookings",
                  "$totalBookings",
                  "+12%",
                  Icons.book_online,
                  Colors.blue,
                ),

                dashboardCard(
                  "Revenue",
                  "₹${revenue.toStringAsFixed(0)}",
                  "+18%",
                  Icons.currency_rupee,
                  Colors.green,
                ),

                dashboardCard(
                  "Districts",
                  "$districts",
                  "95%",
                  Icons.location_city,
                  Colors.orange,
                ),

                dashboardCard(
                  "Pending",
                  "$pending",
                  "-4%",
                  Icons.pending_actions,
                  Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 24),

            ////////////////////////////////////////////////////
            /// LIVE + ALERTS

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                //////////////////////////////////////////////////
                /// LIVE

                Expanded(
                  flex: 2,

                  child: Container(
                    padding:
                        const EdgeInsets.all(20),

                    decoration:
                        boxDecoration(),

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
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        liveTile(
                          Icons.book_online,
                          "Booking Created",
                          "BK-9081 • Karnal",
                          Colors.blue,
                        ),

                        liveTile(
                          Icons.science,
                          "Sample Collected",
                          "Runner R-12 • Panipat",
                          Colors.green,
                        ),

                        liveTile(
                          Icons.upload_file,
                          "Report Uploaded",
                          "Dr Khanna Lab",
                          Colors.orange,
                        ),

                        liveTile(
                          Icons.local_shipping,
                          "Sample In Transit",
                          "Karnal → Gurgaon",
                          Colors.purple,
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
                        const EdgeInsets.all(20),

                    decoration:
                        boxDecoration(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(
                          "State Alerts",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        alertTile(
                          "TAT Delay",
                          "Dr Khanna Lab",
                          Colors.red,
                        ),

                        alertTile(
                          "Low Collection",
                          "Panipat",
                          Colors.orange,
                        ),

                        alertTile(
                          "Runner Delay",
                          "Faridabad",
                          Colors.amber,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            ////////////////////////////////////////////////////
            /// ANALYTICS

            Row(
              children: [

                Expanded(
                  child: Container(
                    height: 320,

                    padding:
                        const EdgeInsets.all(20),

                    decoration:
                        boxDecoration(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(
                          "Booking Analytics",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Expanded(
                          child: LineChart(

                            LineChartData(

                              gridData:
                                  FlGridData(
                                show: true,
                              ),

                              borderData:
                                  FlBorderData(
                                show: false,
                              ),

                              lineBarsData: [

                                LineChartBarData(

                                  isCurved: true,

                                  barWidth: 4,

                                  spots: const [

                                    FlSpot(0, 2),
                                    FlSpot(1, 3),
                                    FlSpot(2, 5),
                                    FlSpot(3, 4),
                                    FlSpot(4, 7),
                                    FlSpot(5, 6),
                                    FlSpot(6, 9),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Container(
                    height: 320,

                    padding:
                        const EdgeInsets.all(20),

                    decoration:
                        boxDecoration(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(
                          "Revenue Analytics",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Expanded(
                          child: PieChart(

                            PieChartData(

                              sections: [

                                PieChartSectionData(
                                  value: 40,
                                  title: "Lab",
                                  radius: 80,
                                ),

                                PieChartSectionData(
                                  value: 30,
                                  title: "SP",
                                  radius: 80,
                                ),

                                PieChartSectionData(
                                  value: 20,
                                  title: "Runner",
                                  radius: 80,
                                ),

                                PieChartSectionData(
                                  value: 10,
                                  title: "Profit",
                                  radius: 80,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            ////////////////////////////////////////////////////
            /// DISTRICT + SLA

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Expanded(
                  flex: 2,
                  child: LiveDistrictTable(),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.all(20),

                    decoration:
                        boxDecoration(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(
                          "Lab SLA Monitoring",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        slaTile(
                          "Dr Khanna Lab",
                          "98%",
                          Colors.green,
                        ),

                        slaTile(
                          "LifeCare Lab",
                          "82%",
                          Colors.orange,
                        ),

                        slaTile(
                          "MediPlus Lab",
                          "61%",
                          Colors.red,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            ////////////////////////////////////////////////////
            /// LOGISTICS + TAT

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Expanded(
                  flex: 2,
                  child: LiveLogisticsPanel(),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.all(20),

                    decoration:
                        boxDecoration(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(
                          "TAT Alerts",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        tatAlert(
                          "CBC Report Delay",
                          "45 mins",
                          Colors.orange,
                        ),

                        tatAlert(
                          "Runner Delay",
                          "22 mins",
                          Colors.red,
                        ),

                        tatAlert(
                          "Lab Processing Slow",
                          "1.4 hrs",
                          Colors.red,
                        ),
                      ],
                    ),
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

////////////////////////////////////////////////////////////
/// KPI CARD

Widget dashboardCard(
  String title,
  String value,
  String growth,
  IconData icon,
  Color color,
) {
  return Container(
    padding: const EdgeInsets.all(18),

    decoration: boxDecoration(),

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

        Expanded(
          child: Column(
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
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                growth,

                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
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
    contentPadding: EdgeInsets.zero,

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
    margin: const EdgeInsets.only(bottom: 14),

    padding: const EdgeInsets.all(14),

    decoration: BoxDecoration(
      color: color.withOpacity(.08),

      borderRadius:
          BorderRadius.circular(14),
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
                CrossAxisAlignment.start,

            children: [

              Text(
                title,

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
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
/// SLA TILE

Widget slaTile(
  String lab,
  String sla,
  Color color,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 14),

    padding: const EdgeInsets.all(14),

    decoration: BoxDecoration(
      color: color.withOpacity(.08),

      borderRadius:
          BorderRadius.circular(14),
    ),

    child: Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      children: [

        Expanded(
          child: Text(
            lab,

            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Text(
          sla,

          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

////////////////////////////////////////////////////////////
/// TAT ALERT

Widget tatAlert(
  String title,
  String delay,
  Color color,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 14),

    padding: const EdgeInsets.all(14),

    decoration: BoxDecoration(
      color: color.withOpacity(.08),

      borderRadius:
          BorderRadius.circular(14),
    ),

    child: Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      children: [

        Expanded(
          child: Text(
            title,

            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Text(
          delay,

          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

////////////////////////////////////////////////////////////
/// BOX

BoxDecoration boxDecoration() {
  return BoxDecoration(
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
  );
}