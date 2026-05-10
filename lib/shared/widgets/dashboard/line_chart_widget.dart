import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class LineChartWidget extends StatelessWidget {
  const LineChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: LineChart(
          LineChartData(
            lineBarsData: [
              LineChartBarData(
                spots: [
                  FlSpot(1, 10),
                  FlSpot(2, 30),
                  FlSpot(3, 20),
                  FlSpot(4, 50),
                ],
                isCurved: true,
              )
            ],
          ),
        ),
      ),
    );
  }
}