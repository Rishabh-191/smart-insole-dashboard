import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/imu_telemetry_provider.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.grey[900],
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'STATUS',
                  style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Consumer<ImuTelemetryProvider>(
                  builder: (context, provider, child) {
                    return Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: provider.isConnected ? Colors.greenAccent : Colors.redAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          provider.currentSource == TelemetrySource.mock ? 'SIMULATED' : 'HARDWARE LIVE',
                          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
            GestureDetector(
              onLongPress: () {
                final provider = Provider.of<ImuTelemetryProvider>(context, listen: false);
                if (provider.currentSource == TelemetrySource.mock) {
                  provider.setSource(TelemetrySource.hardware);
                } else {
                  provider.setSource(TelemetrySource.mock);
                }
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'STEP COUNT',
                    style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Selector<ImuTelemetryProvider, int>(
                    selector: (_, provider) => provider.stepCount,
                    builder: (context, stepCount, child) {
                      return Text(
                        '$stepCount',
                        style: const TextStyle(
                          color: Colors.blueAccent,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
