import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/imu_telemetry_provider.dart';

class AccIndicators extends StatelessWidget {
  const AccIndicators({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ImuTelemetryProvider>(
      builder: (context, provider, child) {
        final data = provider.latestData;
        return Row(
          children: [
            _buildValueBox('ACC X', data?.accX ?? 0.0, Colors.redAccent),
            const SizedBox(width: 8),
            _buildValueBox('ACC Y', data?.accY ?? 0.0, Colors.greenAccent),
            const SizedBox(width: 8),
            _buildValueBox('ACC Z', data?.accZ ?? 0.0, Colors.blueAccent),
          ],
        );
      },
    );
  }

  Widget _buildValueBox(String label, double value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(8),
          border: Border(left: BorderSide(color: color, width: 3)),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              value.toStringAsFixed(2),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
