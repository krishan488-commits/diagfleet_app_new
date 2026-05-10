import 'package:flutter/material.dart';

import '../service/dashboard_service.dart';

class DashboardController extends ChangeNotifier {

  ////////////////////////////////////////////////////////////
  /// SERVICE

  final DashboardService _service =
      DashboardService();

  ////////////////////////////////////////////////////////////
  /// ROLE

  String role = "ADM";

  ////////////////////////////////////////////////////////////
  /// ROLE NAME

  String get roleName {

    switch (role) {

      ////////////////////////////////////////////////////////
      /// ADMIN

      case "ADM":
        return "Admin";

      ////////////////////////////////////////////////////////
      /// STATE HEAD

      case "SH":
        return "State Head";

      ////////////////////////////////////////////////////////
      /// DISTRICT HEAD

      case "DH":
        return "District Head";

      ////////////////////////////////////////////////////////
      /// BDE

      case "BDE":
        return "BDE";

      ////////////////////////////////////////////////////////
      /// PHLEBO

      case "PHL":
        return "Phlebo";

      ////////////////////////////////////////////////////////
      /// RUNNER

      case "RUN":
        return "Runner";

      ////////////////////////////////////////////////////////
      /// SERVICE POINT

      case "SP":
        return "Service Point";

      ////////////////////////////////////////////////////////
      /// HEALTH MITRA

      case "HM":
        return "Health Mitra";

      ////////////////////////////////////////////////////////
      /// FINANCE

      case "FIN":
        return "Finance";

      ////////////////////////////////////////////////////////
      /// DEFAULT

      default:
        return "Dashboard";
    }
  }

  ////////////////////////////////////////////////////////////
  /// FILTERS

  String filter = "Today";

  DateTimeRange? customRange;

  ////////////////////////////////////////////////////////////
  /// SEARCH

  String search = "";

  ////////////////////////////////////////////////////////////
  /// KPI DATA

  int totalBookings = 0;

  double revenue = 0;

  int pending = 0;

  int inTransit = 0;

  ////////////////////////////////////////////////////////////
  /// UI STATE

  bool loading = false;

  ////////////////////////////////////////////////////////////
  /// LOAD DASHBOARD

  Future<void> loadDashboard() async {

    try {

      ////////////////////////////////////////////////////////
      /// LOADING START

      loading = true;

      notifyListeners();

      ////////////////////////////////////////////////////////
      /// DATE RANGE

      final (from, to) = getRange();

      debugPrint("📊 Loading Dashboard...");
      debugPrint("FROM: $from TO: $to");

      ////////////////////////////////////////////////////////
      /// KPI FETCH

      totalBookings =
          await _service.getTotalBookings(
        from,
        to,
      );

      revenue =
          await _service.getTotalRevenue(
        from,
        to,
      );

      pending =
          await _service.getPendingBookings(
        from,
        to,
      );

      inTransit =
          await _service.getInTransit(
        from,
        to,
      );

      debugPrint("✅ Dashboard Loaded");

    } catch (e) {

      ////////////////////////////////////////////////////////
      /// ERROR

      debugPrint(
        "🔥 Dashboard Error: $e",
      );

      ////////////////////////////////////////////////////////
      /// FALLBACK VALUES

      totalBookings = 0;

      revenue = 0;

      pending = 0;

      inTransit = 0;

    } finally {

      ////////////////////////////////////////////////////////
      /// LOADING END

      loading = false;

      notifyListeners();
    }
  }

  ////////////////////////////////////////////////////////////
  /// SEARCH

  void setSearch(String value) {

    search = value;

    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// FILTER CHANGE

  void setFilter(String value) {

    filter = value;

    loadDashboard();
  }

  ////////////////////////////////////////////////////////////
  /// CUSTOM RANGE

  void setCustomRange(
    DateTimeRange range,
  ) {

    customRange = range;

    filter = "Custom";

    loadDashboard();
  }

  ////////////////////////////////////////////////////////////
  /// GET DATE RANGE

  (DateTime?, DateTime?) getRange() {

    final now = DateTime.now();

    switch (filter) {

      ////////////////////////////////////////////////////////
      /// TODAY

      case "Today":

        return (
          DateTime(
            now.year,
            now.month,
            now.day,
          ),
          now,
        );

      ////////////////////////////////////////////////////////
      /// WEEK

      case "Week":

        return (
          now.subtract(
            const Duration(days: 7),
          ),
          now,
        );

      ////////////////////////////////////////////////////////
      /// MONTH

      case "Month":

        return (
          DateTime(
            now.year,
            now.month - 1,
            now.day,
          ),
          now,
        );

      ////////////////////////////////////////////////////////
      /// CUSTOM

      case "Custom":

        if (customRange != null) {

          return (
            customRange!.start,
            customRange!.end,
          );
        }

        return (null, null);

      ////////////////////////////////////////////////////////
      /// DEFAULT

      default:

        return (null, null);
    }
  }
}