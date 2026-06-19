import 'dart:async';
import '../models/imu_data.dart';

/// Service that simulates a high-frequency IMU telemetry stream (100Hz).
/// In a production app, this would be replaced with a Bluetooth Low Energy (BLE)
/// or WebSocket service.
class MockTelemetryService {
  StreamController<ImuData>? _controller;
  Timer? _timer;
  int _tickCount = 0;

  /// Starts broadcasting mock IMU data at the specified frequency (default 100Hz).
  Stream<ImuData> get telemetryStream {
    _controller = StreamController<ImuData>.broadcast();
    _startSimulation();
    return _controller!.stream;
  }

  void _startSimulation() {
    _timer?.cancel();
    // 10ms interval = 100Hz
    _timer = Timer.periodic(const Duration(milliseconds: 10), (timer) {
      if (_controller != null && !_controller!.isClosed) {
        final data = ImuData.mock(DateTime.now(), _tickCount.toDouble());
        _controller!.add(data);
        _tickCount++;
      }
    });
  }

  void stopSimulation() {
    _timer?.cancel();
    _controller?.close();
  }
}
