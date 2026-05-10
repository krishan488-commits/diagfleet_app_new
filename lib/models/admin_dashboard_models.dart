import 'package:flutter/material.dart';

class AdminMetric {
  final String label;
  final String value;
  final String change;
  final IconData icon;
  final Color color;
  final bool positive;

  const AdminMetric({
    required this.label,
    required this.value,
    required this.change,
    required this.icon,
    required this.color,
    required this.positive,
  });
}

class RevenuePoint {
  final String label;
  final double revenue;
  final double bookings;

  const RevenuePoint({
    required this.label,
    required this.revenue,
    required this.bookings,
  });
}

class StatePerformance {
  final String state;
  final int districts;
  final int samples;
  final double revenue;
  final double sla;

  const StatePerformance({
    required this.state,
    required this.districts,
    required this.samples,
    required this.revenue,
    required this.sla,
  });
}

class ApprovalQueueItem {
  final String id;
  final String name;
  final String type;
  final String location;
  final String submittedAt;
  final String risk;
  final String status;

  const ApprovalQueueItem({
    required this.id,
    required this.name,
    required this.type,
    required this.location,
    required this.submittedAt,
    required this.risk,
    required this.status,
  });
}

class ActivityEvent {
  final String title;
  final String actor;
  final String time;
  final IconData icon;
  final Color color;

  const ActivityEvent({
    required this.title,
    required this.actor,
    required this.time,
    required this.icon,
    required this.color,
  });
}

class TeamUser {
  final String name;
  final String role;
  final String territory;
  final String status;
  final String lastSeen;
  final double rating;

  const TeamUser({
    required this.name,
    required this.role,
    required this.territory,
    required this.status,
    required this.lastSeen,
    required this.rating,
  });
}

class TerritoryNode {
  final String name;
  final String owner;
  final int districts;
  final int servicePoints;
  final int activeUsers;
  final double coverage;

  const TerritoryNode({
    required this.name,
    required this.owner,
    required this.districts,
    required this.servicePoints,
    required this.activeUsers,
    required this.coverage,
  });
}

class FinanceSummary {
  final String title;
  final String amount;
  final String note;
  final Color color;

  const FinanceSummary({
    required this.title,
    required this.amount,
    required this.note,
    required this.color,
  });
}
