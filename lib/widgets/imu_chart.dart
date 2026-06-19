import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/imu_telemetry_provider.dart';
import '../models/imu_data.dart';

class ImuChart extends StatelessWidget {
  const ImuChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ACCELEROMETER (X, Y, Z)',
            style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Consumer<ImuTelemetryProvider>(
              builder: (context, provider, child) {
                final history = provider.history;
                if (history.isEmpty) {
                  return const Center(child: Text('Waiting for data...', style: TextStyle(color: Colors.grey)));
                }
                return LineChart(
                  LineChartData(
                    lineTouchData: const LineTouchData(enabled: false),
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      _generateLine(history, (d) => d.accX, Colors.redAccent.withAlpha(204)),
                      _generateLine(history, (d) => d.accY, Colors.greenAccent.withAlpha(204)),
                      _generateLine(history, (d) => d.accZ, Colors.blueAccent.withAlpha(204)),
                    ],
                    minY: -5,
                    maxY: 20,
                    minX: 0,
                    maxX: 200,
                  ),
                  duration: Duration.zero,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  LineChartBarData _generateLine(List<ImuData> history, double Function(ImuData) getValue, Color color) {
    final spots = <FlSpot>[];
    for (int i = 0; i < history.length; i++) {
      spots.add(FlSpot(i.toDouble(), getValue(history[i])));
    }
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      color: color,
      barWidth: 2.2,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(show: false),
    );
  }
}
