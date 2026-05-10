import 'package:flutter/material.dart';

class StateHeadDashboardScreen extends StatelessWidget {
  const StateHeadDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      color: const Color(0xfff5f7fb),

      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// PAGE TITLE
            const Text(
              "State Head Dashboard",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// KPI ROW
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              crossAxisCount: 4,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2.3,

              children: [

                dashboardCard(
                  "Bookings",
                  "8,347",
                  Icons.book_online,
                  Colors.blue,
                ),

                dashboardCard(
                  "Revenue",
                  "₹12.4L",
                  Icons.currency_rupee,
                  Colors.green,
                ),

                dashboardCard(
                  "Districts",
                  "21",
                  Icons.location_city,
                  Colors.orange,
                ),

                dashboardCard(
                  "Pending",
                  "312",
                  Icons.pending_actions,
                  Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// LIVE + ALERTS
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Expanded(
                  flex: 2,

                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: boxDecoration(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const Text(
                          "Live Operations",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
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
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: boxDecoration(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const Text(
                          "State Alerts",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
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

            /// DISTRICT TABLE
            Container(
              padding: const EdgeInsets.all(20),
              decoration: boxDecoration(),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(
                    "District Performance",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  DataTable(
                    columns: const [

                      DataColumn(label: Text("District")),
                      DataColumn(label: Text("Bookings")),
                      DataColumn(label: Text("Revenue")),
                      DataColumn(label: Text("Growth")),
                    ],

                    rows: const [

                      DataRow(cells: [
                        DataCell(Text("Karnal")),
                        DataCell(Text("1245")),
                        DataCell(Text("₹2.4L")),
                        DataCell(Text("+18%")),
                      ]),

                      DataRow(cells: [
                        DataCell(Text("Panipat")),
                        DataCell(Text("980")),
                        DataCell(Text("₹1.9L")),
                        DataCell(Text("+10%")),
                      ]),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// ANALYTICS
            Row(
              children: [

                Expanded(
                  child: analyticsBox(
                    "Booking Analytics",
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: analyticsBox(
                    "Revenue Analytics",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// MAP + TEAM
            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Expanded(
                  flex: 2,
                  child: analyticsBox("Haryana Map"),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: boxDecoration(),

                    child: Column(
                      children: [

                        teamTile(
                          "BDE",
                          "22 Active",
                          Colors.blue,
                        ),

                        teamTile(
                          "Phlebo",
                          "48 Active",
                          Colors.green,
                        ),

                        teamTile(
                          "Runner",
                          "17 Active",
                          Colors.orange,
                        ),

                        teamTile(
                          "Health Mitra",
                          "120 Active",
                          Colors.purple,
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

Widget dashboardCard(
  String title,
  String value,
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

            const SizedBox(height: 8),

            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        )
      ],
    ),
  );
}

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
        )
      ],
    ),
  );
}

Widget analyticsBox(String title) {
  return Container(
    height: 280,

    decoration: boxDecoration(),

    child: Center(
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

Widget teamTile(
  String title,
  String value,
  Color color,
) {
  return ListTile(
    leading: CircleAvatar(
      backgroundColor:
          color.withOpacity(.12),

      child: Icon(
        Icons.people,
        color: color,
      ),
    ),

    title: Text(title),
    subtitle: Text(value),
  );
}

BoxDecoration boxDecoration() {
  return BoxDecoration(
    color: Colors.white,

    borderRadius:
        BorderRadius.circular(18),

    boxShadow: const [

      BoxShadow(
        blurRadius: 10,
        color: Colors.black12,
        offset: Offset(0, 4),
      ),
    ],
  );
}