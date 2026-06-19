import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/imu_telemetry_provider.dart';

class GaitMetrics extends StatelessWidget {
  const GaitMetrics({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'GAIT ANALYTICS',
            style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildMetricRow('Pronation Index', (p) => p.pronationIndex.toStringAsFixed(2), '°'),
          const Divider(color: Colors.grey),
          _buildMetricRow('Symmetry Score', (p) => p.symmetryScore.toStringAsFixed(1), '%'),
          const Divider(color: Colors.grey),
          _buildMetricRow('Cadence', (p) => '112', 'spm'),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String Function(ImuTelemetryProvider) getValue, String unit) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          Consumer<ImuTelemetryProvider>(
            builder: (context, provider, child) {
              return Text(
                '${getValue(provider)} $unit',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              );
            },
          ),
        ],
      ),
    );
  }
}
