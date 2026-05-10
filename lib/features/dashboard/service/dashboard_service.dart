import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardService {
  final _db = FirebaseFirestore.instance;

  /// 🔹 BASE QUERY
  Query _bookingBaseQuery(DateTime? from, DateTime? to) {
    Query q = _db.collection('bookings');

    if (from != null) {
      q = q.where(
        'createdAt',
        isGreaterThanOrEqualTo: Timestamp.fromDate(from),
      );
    }

    if (to != null) {
      q = q.where(
        'createdAt',
        isLessThanOrEqualTo: Timestamp.fromDate(to),
      );
    }

    return q;
  }

  /// 📊 KPI: TOTAL BOOKINGS
  Future<int> getTotalBookings(DateTime? from, DateTime? to) async {
    try {
      final snap = await _bookingBaseQuery(from, to)
          .orderBy('createdAt', descending: true)
          .get();
      return snap.size;
    } catch (e) {
      print("🔥 TotalBookings Error: $e");
      return 0;
    }
  }

  /// 💰 KPI: REVENUE
  Future<double> getTotalRevenue(DateTime? from, DateTime? to) async {
    try {
      final snap = await _bookingBaseQuery(from, to)
          .orderBy('createdAt', descending: true)
          .get();

      double total = 0;

      for (var d in snap.docs) {
        final data = d.data() as Map<String, dynamic>;
        total += (data['totalAmount'] ?? 0).toDouble();
      }

      return total;
    } catch (e) {
      print("🔥 Revenue Error: $e");
      return 0;
    }
  }

  /// 📦 KPI: PENDING
  Future<int> getPendingBookings(DateTime? from, DateTime? to) async {
    try {
      final snap = await _bookingBaseQuery(from, to)
          .where('status', isEqualTo: 'Booked')
          .orderBy('createdAt', descending: true)
          .get();

      return snap.size;
    } catch (e) {
      print("🔥 Pending Error: $e");
      return 0;
    }
  }

  /// 🚚 KPI: IN TRANSIT
  Future<int> getInTransit(DateTime? from, DateTime? to) async {
    try {
      final snap = await _bookingBaseQuery(from, to)
          .where('status', isEqualTo: 'In Transit')
          .orderBy('createdAt', descending: true)
          .get();

      return snap.size;
    } catch (e) {
      print("🔥 InTransit Error: $e");
      return 0;
    }
  }

  /// 🔄 REAL-TIME STREAM
  Stream<QuerySnapshot> bookingsStream(DateTime? from, DateTime? to) {
    return _bookingBaseQuery(from, to)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// 📈 TREND DATA
  Future<List<double>> getTrendData(
    DateTime? from,
    DateTime? to,
    String type,
  ) async {
    try {
      final snap = await _bookingBaseQuery(from, to)
          .orderBy('createdAt')
          .get();

      final start = from ??
          DateTime.now().subtract(const Duration(days: 6));
      final end = to ?? DateTime.now();

      Map<String, double> daily = {};

      DateTime cursor = DateTime(start.year, start.month, start.day);

      while (!cursor.isAfter(end)) {
        final key = "${cursor.day}/${cursor.month}";
        daily[key] = 0;
        cursor = cursor.add(const Duration(days: 1));
      }

      for (var d in snap.docs) {
        final data = d.data() as Map<String, dynamic>;
        final created =
            (data['createdAt'] as Timestamp?)?.toDate();

        if (created == null) continue;

        final key = "${created.day}/${created.month}";

        if (!daily.containsKey(key)) continue;

        if (type == "revenue") {
          daily[key] =
              daily[key]! + (data['totalAmount'] ?? 0).toDouble();
        } else {
          daily[key] = daily[key]! + 1;
        }
      }

      return daily.values.toList();
    } catch (e) {
      print("🔥 Trend Error: $e");
      return [];
    }
  }

  /// 🗺️ DISTRICT ANALYTICS (UPGRADED)
  Future<List<Map<String, dynamic>>> getDistrictStats(
    DateTime? from,
    DateTime? to,
  ) async {
    final snap = await _bookingBaseQuery(from, to).get();

    final Map<String, Map<String, dynamic>> map = {};

    for (var d in snap.docs) {
      final data = d.data() as Map<String, dynamic>;

      final district = (data['district'] ?? 'Unknown').toString();

      map.putIfAbsent(district, () => {
        "district": district,
        "bookings": 0,
        "revenue": 0.0,
      });

      map[district]!["bookings"] += 1;
      map[district]!["revenue"] +=
          (data['totalAmount'] ?? 0).toDouble();
    }

    final list = map.values.toList();

    list.sort((a, b) =>
        (b['bookings'] as int).compareTo(a['bookings'] as int));

    return list;
  }

  /// 🧪 LAB PERFORMANCE (UPGRADED)
  Future<List<Map<String, dynamic>>> getLabPerformance(
    DateTime? from,
    DateTime? to,
  ) async {
    final snap = await _bookingBaseQuery(from, to).get();

    final Map<String, Map<String, dynamic>> map = {};

    for (var d in snap.docs) {
      final data = d.data() as Map<String, dynamic>;

      final lab = (data['labName'] ?? 'Unknown').toString();

      map.putIfAbsent(lab, () => {
        "lab": lab,
        "bookings": 0,
        "revenue": 0.0,
      });

      map[lab]!["bookings"] += 1;
      map[lab]!["revenue"] +=
          (data['totalAmount'] ?? 0).toDouble();
    }

    final list = map.values.toList();

    list.sort((a, b) =>
        (b['revenue'] as double).compareTo(a['revenue'] as double));

    return list.take(5).toList();
  }

  /// 📍 HEATMAP DATA (SAFE)
  Future<List<Map<String, dynamic>>> getHeatmapPoints(
    DateTime? from,
    DateTime? to,
  ) async {
    final snap = await _bookingBaseQuery(from, to).get();

    return snap.docs.map((d) {
      final data = d.data() as Map<String, dynamic>;

      final lat = (data['lat'] ?? 0).toDouble();
      final lng = (data['lng'] ?? 0).toDouble();

      return {
        "lat": lat,
        "lng": lng,
        "weight": 1,
      };
    }).where((p) => p['lat'] != 0 && p['lng'] != 0).toList();
  }
}