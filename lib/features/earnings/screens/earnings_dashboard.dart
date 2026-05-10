import 'package:flutter/material.dart';
import '../service/earnings_service.dart';

class EarningsDashboard extends StatefulWidget {
  final String userId;

  const EarningsDashboard({super.key, required this.userId});

  @override
  State<EarningsDashboard> createState() => _EarningsDashboardState();
}

class _EarningsDashboardState extends State<EarningsDashboard> {
  double earnings = 0;
  double penalty = 0;
  double net = 0;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data =
        await EarningsService().getNetEarnings(widget.userId);

    setState(() {
      earnings = data['earnings']!;
      penalty = data['penalty']!;
      net = data['net']!;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Earnings Dashboard")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  _card("Total Earnings", earnings, Colors.green),
                  _card("Penalty", penalty, Colors.red),
                  _card("Net Payable", net, Colors.blue),

                ],
              ),
            ),
    );
  }

  Widget _card(String title, double value, Color color) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        title: Text(title),
        trailing: Text(
          "₹${value.toStringAsFixed(0)}",
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}