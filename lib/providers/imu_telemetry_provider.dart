import 'dart:async';
import 'dart:collection';
import 'package:flutter/material.dart';
import '../models/imu_data.dart';
import '../services/mock_telemetry_service.dart';
import '../services/udp_telemetry_service.dart';

enum TelemetrySource { mock, hardware }

class ImuTelemetryProvider extends ChangeNotifier {
  final MockTelemetryService _mockService = MockTelemetryService();
  final UdpTelemetryService _udpService = UdpTelemetryService();
  StreamSubscription<ImuData>? _subscription;

  TelemetrySource _currentSource = TelemetrySource.mock;
  TelemetrySource get currentSource => _currentSource;

  // Buffer for charts (last 200 samples = 2 seconds at 100Hz)
  final List<ImuData> _history = [];
  final int _maxHistory = 200;

  int _stepCount = 0;
  bool _isConnected = false;
  ImuData? _latestData;

  // Gait Metrics (calculated)
  double _pronationIndex = 0.0;
  double _symmetryScore = 0.0;
  int _notificationThrottleCount = 0;

  // Getters
  List<ImuData> get history => UnmodifiableListView(_history);
  int get stepCount => _stepCount;
  bool get isConnected => _isConnected;
  ImuData? get latestData => _latestData;
  double get pronationIndex => _pronationIndex;
  double get symmetryScore => _symmetryScore;

  ImuTelemetryProvider() {
    setSource(TelemetrySource.mock); // Default to mock
  }

  void setSource(TelemetrySource source) async {
    _subscription?.cancel();
    _history.clear();
    _currentSource = source;
    
    if (source == TelemetrySource.mock) {
      _isConnected = true;
      _subscription = _mockService.telemetryStream.listen(_processNewData);
    } else {
      _isConnected = false; // Will set true when first packet arrives
      await _udpService.startListening(4242);
      _subscription = _udpService.telemetryStream.listen((data) {
        if (!_isConnected) {
          _isConnected = true;
          notifyListeners();
        }
        _processNewData(data);
      });
    }
    notifyListeners();
  }

  void _processNewData(ImuData data) {
    _latestData = data;
    
    // Add to history for charts
    _history.add(data);
    if (_history.length > _maxHistory) {
      _history.removeAt(0);
    }

    // Basic Step Counting Logic (Simulated threshold)
    // We look for a "peak" where Acc Z crosses 11.0 m/s^2 (slightly above gravity)
    // and was previously below it, to prevent double-counting the same step.
    const double threshold = 11.0;
    if (data.accZ > threshold && (_history.length < 2 || _history[_history.length - 2].accZ <= threshold)) {
      _stepCount++;
    }

    // Mock Gait Analysis Calculations
    _calculateGaitMetrics(data);

    // Performance Optimization: Throttle UI updates to ~33Hz (every 3rd sample)
    // Using a dedicated counter to ensure consistent updates even after buffer is full
    _notificationThrottleCount++;
    if (_notificationThrottleCount >= 3) {
      _notificationThrottleCount = 0;
      notifyListeners();
    }
  }

  void _calculateGaitMetrics(ImuData data) {
    // Current gait analysis implementation uses basic derivative estimation
    // In production, this would be replaced by a windowed FFT or KALMAN filter
    _pronationIndex = (data.gyroX.abs() * 0.12).clamp(0.0, 10.0);
    _symmetryScore = 94.0 + (data.accY * 0.45);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _mockService.stopSimulation();
    _udpService.stop();
    super.dispose();
  }
}
