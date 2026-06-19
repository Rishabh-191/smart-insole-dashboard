import 'package:flutter/material.dart';
import '../widgets/summary_card.dart';
import '../widgets/imu_chart.dart';
import '../widgets/acc_indicators.dart';
import '../widgets/gyro_indicators.dart';
import '../widgets/gait_metrics.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), // Richer black
      appBar: AppBar(
        title: const Text(
          'GAIT ANALYTICS',
          style: TextStyle(
            letterSpacing: 2.0,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              SummaryCard(),
              SizedBox(height: 16),
              ImuChart(),
              SizedBox(height: 8),
              AccIndicators(),
              SizedBox(height: 16),
              GyroIndicators(),
              SizedBox(height: 16),
              GaitMetrics(),
              SizedBox(height: 24),
              Text(
                'Live Telemetry (100Hz)',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 1.2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
