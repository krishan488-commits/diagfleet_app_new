import 'package:flutter/material.dart';

import '../models/admin_dashboard_models.dart';

class MockAdminDataService {
  const MockAdminDataService();

  Future<List<AdminMetric>> metrics() async {
    await Future<void>.delayed(const Duration(milliseconds: 280));
    return const [
      AdminMetric(
        label: 'National revenue',
        value: 'Rs 8.42 Cr',
        change: '+18.4% MoM',
        icon: Icons.currency_rupee,
        color: Color(0xFF0EA5E9),
        positive: true,
      ),
      AdminMetric(
        label: 'Samples today',
        value: '18,420',
        change: '+2,104 vs avg',
        icon: Icons.biotech_outlined,
        color: Color(0xFF10B981),
        positive: true,
      ),
      AdminMetric(
        label: 'Pending approvals',
        value: '146',
        change: '34 high priority',
        icon: Icons.fact_check_outlined,
        color: Color(0xFFF59E0B),
        positive: false,
      ),
      AdminMetric(
        label: 'Open complaints',
        value: '28',
        change: '-9 since yesterday',
        icon: Icons.support_agent,
        color: Color(0xFFEF4444),
        positive: true,
      ),
    ];
  }

  List<RevenuePoint> revenueTrend() => const [
        RevenuePoint(label: 'Jan', revenue: 42, bookings: 19),
        RevenuePoint(label: 'Feb', revenue: 48, bookings: 22),
        RevenuePoint(label: 'Mar', revenue: 51, bookings: 24),
        RevenuePoint(label: 'Apr', revenue: 57, bookings: 27),
        RevenuePoint(label: 'May', revenue: 64, bookings: 31),
        RevenuePoint(label: 'Jun', revenue: 72, bookings: 36),
        RevenuePoint(label: 'Jul', revenue: 78, bookings: 39),
      ];

  List<StatePerformance> statePerformance() => const [
        StatePerformance(state: 'Maharashtra', districts: 31, samples: 6420, revenue: 142, sla: 96.4),
        StatePerformance(state: 'Karnataka', districts: 22, samples: 5180, revenue: 118, sla: 94.8),
        StatePerformance(state: 'Delhi NCR', districts: 11, samples: 3920, revenue: 96, sla: 97.1),
        StatePerformance(state: 'Gujarat', districts: 18, samples: 3480, revenue: 82, sla: 93.7),
        StatePerformance(state: 'Telangana', districts: 14, samples: 2870, revenue: 69, sla: 95.2),
      ];

  List<ApprovalQueueItem> approvals() => const [
        ApprovalQueueItem(id: 'APR-2041', name: 'Aarogyam Diagnostics', type: 'Lab Partner', location: 'Pune, MH', submittedAt: '18 min ago', risk: 'Low', status: 'KYC verified'),
        ApprovalQueueItem(id: 'APR-2038', name: 'North Health Franchise', type: 'Franchise', location: 'Gurugram, HR', submittedAt: '42 min ago', risk: 'Medium', status: 'Agreement review'),
        ApprovalQueueItem(id: 'APR-2036', name: 'Sanjay Kumar', type: 'Health Mitra', location: 'Lucknow, UP', submittedAt: '1 hr ago', risk: 'Low', status: 'Training due'),
        ApprovalQueueItem(id: 'APR-2032', name: 'Metro Path Lab', type: 'Diagnostic Partner', location: 'Hyderabad, TS', submittedAt: '3 hr ago', risk: 'High', status: 'NABL pending'),
      ];

  List<ActivityEvent> activityFeed() => const [
        ActivityEvent(title: 'Territory reassigned for West Pune cluster', actor: 'Ops Command', time: '4 min ago', icon: Icons.map_outlined, color: Color(0xFF2563EB)),
        ActivityEvent(title: 'Wallet top-up approved for 12 service points', actor: 'Finance Desk', time: '16 min ago', icon: Icons.account_balance_wallet_outlined, color: Color(0xFF10B981)),
        ActivityEvent(title: 'Complaint escalated: delayed pickup SLA breach', actor: 'Care Team', time: '31 min ago', icon: Icons.priority_high, color: Color(0xFFEF4444)),
        ActivityEvent(title: 'API key rotated for partner integration', actor: 'System', time: '49 min ago', icon: Icons.api_outlined, color: Color(0xFF7C3AED)),
      ];

  List<TeamUser> users() => const [
        TeamUser(name: 'Dr. Meera Iyer', role: 'Lab Admin', territory: 'Mumbai West', status: 'Active', lastSeen: 'Online', rating: 4.9),
        TeamUser(name: 'Rohit Sharma', role: 'Franchise Owner', territory: 'Pune North', status: 'Active', lastSeen: '12 min ago', rating: 4.7),
        TeamUser(name: 'Anita Verma', role: 'Health Mitra', territory: 'Delhi South', status: 'Training', lastSeen: '1 hr ago', rating: 4.5),
        TeamUser(name: 'Karan Singh', role: 'Runner', territory: 'Gurugram', status: 'Suspended', lastSeen: 'Yesterday', rating: 3.8),
        TeamUser(name: 'Nisha Rao', role: 'Phlebo', territory: 'Hyderabad East', status: 'Active', lastSeen: 'Online', rating: 4.8),
      ];

  List<TerritoryNode> territories() => const [
        TerritoryNode(name: 'West Zone', owner: 'Aditi Kulkarni', districts: 53, servicePoints: 218, activeUsers: 2840, coverage: 92),
        TerritoryNode(name: 'North Zone', owner: 'Vikram Sethi', districts: 47, servicePoints: 176, activeUsers: 2210, coverage: 88),
        TerritoryNode(name: 'South Zone', owner: 'Pranav Menon', districts: 61, servicePoints: 244, activeUsers: 3120, coverage: 95),
        TerritoryNode(name: 'East Zone', owner: 'Rhea Banerjee', districts: 39, servicePoints: 132, activeUsers: 1490, coverage: 81),
      ];

  List<FinanceSummary> finance() => const [
        FinanceSummary(title: 'Settled payouts', amount: 'Rs 2.18 Cr', note: '4,812 transactions cleared', color: Color(0xFF10B981)),
        FinanceSummary(title: 'Pending settlement', amount: 'Rs 38.4 L', note: 'T+1 cycle in progress', color: Color(0xFFF59E0B)),
        FinanceSummary(title: 'Commission pool', amount: 'Rs 74.6 L', note: 'Franchise and field payouts', color: Color(0xFF2563EB)),
        FinanceSummary(title: 'Refund exposure', amount: 'Rs 5.2 L', note: '142 open refund cases', color: Color(0xFFEF4444)),
      ];
}
