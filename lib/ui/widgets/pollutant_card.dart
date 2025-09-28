import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PollutantCard extends StatelessWidget {
  final String name;
  final double value;
  final double safeLimit;
  final String unit;
  final List<double> history;

  const PollutantCard({
    super.key,
    required this.name,
    required this.value,
    required this.safeLimit,
    required this.unit,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    Color indicatorColor = value <= safeLimit
        ? Colors.greenAccent
        : Colors.redAccent;

    return Card(
      color: const Color.fromARGB(131, 90, 126, 149), // deep navy
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: SizedBox(
        width: 120, // fixed width for horizontal scroll
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${value.toStringAsFixed(1)} $unit',
                style: const TextStyle(fontSize: 14, color: Colors.white70),
              ),
              const SizedBox(height: 4),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: indicatorColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(show: false),
                    titlesData: FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: history
                            .asMap()
                            .entries
                            .map((e) => FlSpot(e.key.toDouble(), e.value))
                            .toList(),
                        isCurved: true,
                        color: Colors.greenAccent,
                        barWidth: 2,
                        dotData: FlDotData(show: false),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
