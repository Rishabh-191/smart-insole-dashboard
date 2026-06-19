import 'dart:math' as math;

class ImuData {
  final double accX;
  final double accY;
  final double accZ;
  final double gyroX;
  final double gyroY;
  final double gyroZ;
  final DateTime timestamp;

  ImuData({
    required this.accX,
    required this.accY,
    required this.accZ,
    required this.gyroX,
    required this.gyroY,
    required this.gyroZ,
    required this.timestamp,
  });

  /// Factory to create a mock data point for simulation.
  /// Uses sine/cosine waves to simulate human gait patterns.
  factory ImuData.mock(DateTime time, double tick) {
    // We simulate a more pronounced vertical impact (Acc Z) to trigger step detection
    // Frequency ~1.9Hz (walking pace), Amplitude 4.0 to cross the 12.0 threshold
    return ImuData(
      accX: math.sin(tick * 0.1) * 2.0,
      accY: math.cos(tick * 0.08) * 1.5,
      accZ: 9.8 + math.sin(tick * 0.12) * 4.0,
      gyroX: math.sin(tick * 0.2) * 50,
      gyroY: math.cos(tick * 0.15) * 30,
      gyroZ: math.sin(tick * 0.05) * 10,
      timestamp: time,
    );
  }
}
