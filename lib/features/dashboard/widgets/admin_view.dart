import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../controller/dashboard_controller.dart';
import '../service/dashboard_service.dart';

import '../../../shared/widgets/dashboard/kpi_card.dart';
import '../../../shared/widgets/dashboard/booking_table.dart';
import '../../../shared/widgets/dashboard/kpi_trend_chart.dart';
import '../../../shared/widgets/dashboard/district_chart.dart';
import '../../../shared/widgets/dashboard/lab_performance.dart';

import '../../../features/tracking/screens/heatmap_screen.dart';

////////////////////////////////////////////////////////////
/// ALERTS

import '../../alerts/widgets/alert_panel.dart';
import '../../alerts/services/alert_service.dart';

class AdminView extends StatefulWidget {

  final DashboardController controller;

  const AdminView({
    super.key,
    required this.controller,
  });

  @override
  State<AdminView> createState() =>
      _AdminViewState();
}

class _AdminViewState
    extends State<AdminView> {

  ////////////////////////////////////////////////////////////
  /// KPI

  String selectedKpi = "all";

  ////////////////////////////////////////////////////////////
  /// CHART

  List<double> trendData = [];

  bool loadingChart = false;

  ////////////////////////////////////////////////////////////
  /// ANALYTICS

  List<Map<String, dynamic>>
      districtData = [];

  List<Map<String, dynamic>>
      labData = [];

  List<Map<String, dynamic>>
      heatmapPoints = [];

  bool loadingAnalytics = false;

  ////////////////////////////////////////////////////////////

  @override
  void initState() {
    super.initState();

    loadTrend("booking");

    loadAnalytics();

    //////////////////////////////////////////////////////////
    /// ALERT ENGINE

    Future.microtask(() {

      AlertService()
          .detectDelayedBookings();

      AlertService()
          .detectLowPerformanceLabs();
    });
  }

  ////////////////////////////////////////////////////////////
  /// LOAD TREND

  Future<void> loadTrend(
    String type,
  ) async {

    setState(() =>
        loadingChart = true);

    final (from, to) =
        widget.controller.getRange();

    final data =
        await DashboardService()
            .getTrendData(
      from,
      to,
      type,
    );

    setState(() {

      trendData = data;

      loadingChart = false;
    });
  }

  ////////////////////////////////////////////////////////////
  /// LOAD ANALYTICS

  Future<void> loadAnalytics() async {

    setState(() =>
        loadingAnalytics = true);

    final (from, to) =
        widget.controller.getRange();

    final service =
        DashboardService();

    final d =
        await service.getDistrictStats(
      from,
      to,
    );

    final l =
        await service.getLabPerformance(
      from,
      to,
    );

    final h =
        await service.getHeatmapPoints(
      from,
      to,
    );

    setState(() {

      districtData =
          List<Map<String, dynamic>>
              .from(d);

      labData =
          List<Map<String, dynamic>>
              .from(l);

      heatmapPoints =
          List<Map<String, dynamic>>
              .from(h);

      loadingAnalytics = false;
    });
  }

  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    final controller =
        widget.controller;

    //////////////////////////////////////////////////////////
    /// LOADING

    if (controller.loading) {

      return const Center(
        child:
            CircularProgressIndicator(),
      );
    }

    //////////////////////////////////////////////////////////

    final (from, to) =
        controller.getRange();

    return Container(
      color:
          const Color(0xfff5f7fb),

      child: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),

        child: SizedBox(
          width: double.infinity,

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              //////////////////////////////////////////////////
              /// HEADER

              Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  ////////////////////////////////////////////////
                  /// DYNAMIC TITLE

                  Text(
                    "${widget.controller.roleName} Dashboard",

                    style:
                        const TextStyle(
                      fontSize: 28,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  ////////////////////////////////////////////////
                  /// FILTER

                  DropdownButton<String>(
                    value:
                        controller.filter,

                    items: [
                      "Today",
                      "Week",
                      "Month",
                    ]
                        .map(
                          (e) =>
                              DropdownMenuItem(
                            value: e,
                            child:
                                Text(e),
                          ),
                        )
                        .toList(),

                    onChanged: (val) {

                      if (val == null) {
                        return;
                      }

                      controller
                          .setFilter(
                              val);

                      loadTrend(
                          "booking");

                      loadAnalytics();
                    },
                  ),
                ],
              ),

              const SizedBox(
                  height: 24),

              //////////////////////////////////////////////////
              /// KPI SECTION

              GridView.count(
                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                crossAxisCount: 4,

                crossAxisSpacing: 16,
                mainAxisSpacing: 16,

                childAspectRatio: 2.3,

                children: [

                  dashboardCard(
                    "Bookings",
                    controller
                        .totalBookings
                        .toString(),
                    Icons.book_online,
                    Colors.blue,
                  ),

                  dashboardCard(
                    "Revenue",
                    "₹${controller.revenue}",
                    Icons.currency_rupee,
                    Colors.green,
                  ),

                  dashboardCard(
                    "Pending",
                    controller.pending
                        .toString(),
                    Icons
                        .pending_actions,
                    Colors.orange,
                  ),

                  dashboardCard(
                    "In Transit",
                    controller
                        .inTransit
                        .toString(),
                    Icons
                        .local_shipping,
                    Colors.purple,
                  ),
                ],
              ),

              const SizedBox(
                  height: 24),

              //////////////////////////////////////////////////
              /// ALERTS

              const Text(
                "🚨 Live Alerts",

                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 12),

              const AlertPanel(),

              const SizedBox(
                  height: 24),

              //////////////////////////////////////////////////
              /// TREND CHART

              if (loadingChart)
                const Center(
                  child:
                      CircularProgressIndicator(),
                ),

              if (!loadingChart &&
                  trendData
                      .isNotEmpty)

                Container(
                  padding:
                      const EdgeInsets
                          .all(20),

                  decoration:
                      BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius
                            .circular(
                                18),

                    boxShadow: const [

                      BoxShadow(
                        blurRadius:
                            10,
                        color: Colors
                            .black12,
                      ),
                    ],
                  ),

                  child:
                      KpiTrendChart(
                    values: trendData,

                    title:
                        selectedKpi
                            .toUpperCase(),

                    color: Colors.blue,
                  ),
                ),

              const SizedBox(
                  height: 24),

              //////////////////////////////////////////////////
              /// FINANCIAL CONTROLS

              Container(
                width:
                    double.infinity,

                padding:
                    const EdgeInsets
                        .all(20),

                decoration:
                    BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                              18),

                  boxShadow: const [

                    BoxShadow(
                      blurRadius: 10,
                      color: Colors
                          .black12,
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      "Financial Controls",

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    Wrap(
                      spacing: 14,
                      runSpacing: 14,

                      children: [

                        _actionButton(
                          title:
                              "Earnings",

                          icon: Icons
                              .currency_rupee,

                          color:
                              Colors.green,

                          onTap: () {

                            Navigator
                                .pushNamed(
                              context,
                              "/earnings",

                              arguments: {
                                "userId":
                                    "PHL-001",
                              },
                            );
                          },
                        ),

                        _actionButton(
                          title:
                              "Penalties",

                          icon:
                              Icons.warning,

                          color:
                              Colors.red,

                          onTap: () {

                            Navigator
                                .pushNamed(
                              context,
                              "/penalties",
                            );
                          },
                        ),

                        _actionButton(
                          title:
                              "Wallet",

                          icon: Icons
                              .account_balance_wallet,

                          color:
                              Colors.blue,

                          onTap: () {

                            Navigator
                                .pushNamed(
                              context,
                              "/wallet",

                              arguments: {
                                "userId":
                                    "PHL-001",
                              },
                            );
                          },
                        ),

                        _actionButton(
                          title:
                              "Ledger",

                          icon: Icons
                              .receipt_long,

                          color:
                              Colors.black,

                          onTap: () {

                            Navigator
                                .pushNamed(
                              context,
                              "/transactions",

                              arguments: {
                                "userId":
                                    "PHL-001",
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 24),

              //////////////////////////////////////////////////
              /// ANALYTICS

              if (loadingAnalytics)
                const Center(
                  child:
                      CircularProgressIndicator(),
                ),

              if (!loadingAnalytics &&
                  districtData
                      .isNotEmpty)

                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      "Analytics Overview",

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    Wrap(
                      spacing: 20,
                      runSpacing: 20,

                      children: [

                        ////////////////////////////////////////////
                        /// DISTRICT CHART

                        SizedBox(
                          width: 700,

                          child:
                              Container(
                            padding:
                                const EdgeInsets
                                    .all(
                                        20),

                            decoration:
                                BoxDecoration(
                              color:
                                  Colors
                                      .white,

                              borderRadius:
                                  BorderRadius.circular(
                                      18),

                              boxShadow:
                                  const [

                                BoxShadow(
                                  blurRadius:
                                      10,
                                  color: Colors
                                      .black12,
                                ),
                              ],
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                const Text(
                                  "District Performance",

                                  style:
                                      TextStyle(
                                    fontSize:
                                        18,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                        20),

                                DistrictChart(
                                  data:
                                      districtData,
                                ),
                              ],
                            ),
                          ),
                        ),

                        ////////////////////////////////////////////
                        /// LAB PERFORMANCE

                        SizedBox(
                          width: 380,

                          child:
                              Container(
                            padding:
                                const EdgeInsets
                                    .all(
                                        20),

                            decoration:
                                BoxDecoration(
                              color:
                                  Colors
                                      .white,

                              borderRadius:
                                  BorderRadius.circular(
                                      18),

                              boxShadow:
                                  const [

                                BoxShadow(
                                  blurRadius:
                                      10,
                                  color: Colors
                                      .black12,
                                ),
                              ],
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                const Text(
                                  "Top Labs",

                                  style:
                                      TextStyle(
                                    fontSize:
                                        18,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                        20),

                                LabPerformanceWidget(
                                  data:
                                      labData,
                                ),

                                const SizedBox(
                                    height:
                                        20),

                                SizedBox(
                                  width:
                                      double.infinity,

                                  child:
                                      ElevatedButton.icon(

                                    icon:
                                        const Icon(
                                      Icons
                                          .map,
                                    ),

                                    label:
                                        const Text(
                                      "Open Heatmap",
                                    ),

                                    onPressed:
                                        () {

                                      Navigator
                                          .push(
                                        context,

                                        MaterialPageRoute(
                                          builder:
                                              (_) =>
                                                  HeatmapScreen(
                                            points:
                                                heatmapPoints,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

              const SizedBox(
                  height: 24),

              //////////////////////////////////////////////////
              /// BOOKINGS

              const Text(
                "Recent Bookings",

                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 12),

              Container(
                height: 500,

                width:
                    double.infinity,

                padding:
                    const EdgeInsets
                        .all(16),

                decoration:
                    BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                              18),

                  boxShadow: const [

                    BoxShadow(
                      blurRadius: 10,
                      color: Colors
                          .black12,
                    ),
                  ],
                ),

                child:
                    StreamBuilder<
                        QuerySnapshot>(

                  stream:
                      DashboardService()
                          .bookingsStream(
                    from,
                    to,
                  ),

                  builder:
                      (context,
                          snapshot) {

                    if (!snapshot
                        .hasData) {

                      return const Center(
                        child:
                            CircularProgressIndicator(),
                      );
                    }

                    final filtered =
                        snapshot
                            .data!
                            .docs
                            .where((doc) {

                      final data =
                          doc.data()
                              as Map<
                                  String,
                                  dynamic>;

                      if (selectedKpi ==
                          "pending") {

                        return data[
                                'status'] ==
                            "Booked";
                      }

                      if (selectedKpi ==
                          "in_transit") {

                        return data[
                                'status'] ==
                            "In Transit";
                      }

                      return true;

                    }).toList();

                    //////////////////////////////////////////////////
                    /// EMPTY

                    if (filtered
                        .isEmpty) {

                      return const Center(
                        child: Text(
                          "No bookings found",
                        ),
                      );
                    }

                    //////////////////////////////////////////////////
                    /// TABLE

                    return BookingTable(
                      bookings:
                          filtered,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// ACTION BUTTON

  Widget _actionButton({

    required String title,

    required IconData icon,

    required Color color,

    required VoidCallback onTap,

  }) {

    return SizedBox(
      width: 220,

      child:
          ElevatedButton.icon(

        icon: Icon(icon),

        label: Text(title),

        style:
            ElevatedButton.styleFrom(

          backgroundColor:
              color,

          foregroundColor:
              Colors.white,

          padding:
              const EdgeInsets.symmetric(
            vertical: 18,
          ),

          shape:
              RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(
                    12),
          ),
        ),

        onPressed: onTap,
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// KPI CARD

  Widget dashboardCard(

    String title,

    String value,

    IconData icon,

    Color color,

  ) {

    return Container(
      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
                18),

        boxShadow: const [

          BoxShadow(
            blurRadius: 10,
            color: Colors.black12,
            offset: Offset(0, 4),
          ),
        ],
      ),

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
                CrossAxisAlignment
                    .start,

            mainAxisAlignment:
                MainAxisAlignment
                    .center,

            children: [

              Text(
                title,

                style:
                    const TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(
                  height: 8),

              Text(
                value,

                style:
                    const TextStyle(
                  fontSize: 24,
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
}