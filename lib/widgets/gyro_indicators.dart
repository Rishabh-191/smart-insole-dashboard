import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/imu_telemetry_provider.dart';

class GyroIndicators extends StatelessWidget {
  const GyroIndicators({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildGauge('GYRO X', (d) => d.gyroX, Colors.orangeAccent)),
        const SizedBox(width: 12),
        Expanded(child: _buildGauge('GYRO Y', (d) => d.gyroY, Colors.purpleAccent)),
        const SizedBox(width: 12),
        Expanded(child: _buildGauge('GYRO Z', (d) => d.gyroZ, Colors.tealAccent)),
      ],
    );
  }

  Widget _buildGauge(String label, double Function(dynamic) getValue, Color color) {
    return Consumer<ImuTelemetryProvider>(
      builder: (context, provider, child) {
        final val = provider.latestData != null ? getValue(provider.latestData!) : 0.0;
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
              const SizedBox(height: 8),
              CircularProgressIndicator(
                value: (val.abs() / 100).clamp(0.0, 1.0),
                color: color,
                backgroundColor: Colors.grey[800],
                strokeWidth: 6,
              ),
              const SizedBox(height: 8),
              Text(
                val.toStringAsFixed(1),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );
      },
    );
  }
}
