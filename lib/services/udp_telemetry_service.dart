import 'dart:io';
import 'dart:convert';
import 'dart:async';
import '../models/imu_data.dart';

class UdpTelemetryService {
  RawDatagramSocket? _socket;
  final StreamController<ImuData> _controller = StreamController<ImuData>.broadcast();

  Stream<ImuData> get telemetryStream => _controller.stream;

  Future<void> startListening(int port) async {
    // Bind to all available network interfaces
    _socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port);
    print('UDP Listening on port $port');
    
    _socket!.listen((RawSocketEvent event) {
      if (event == RawSocketEvent.read) {
        Datagram? dg = _socket!.receive();
        if (dg == null) return;

        try {
          final String message = utf8.decode(dg.data);
          final List<String> parts = message.split(',');

          if (parts.length == 6) {
            final data = ImuData(
              accX: double.tryParse(parts[0]) ?? 0.0,
              accY: double.tryParse(parts[1]) ?? 0.0,
              accZ: double.tryParse(parts[2]) ?? 0.0,
              gyroX: double.tryParse(parts[3]) ?? 0.0,
              gyroY: double.tryParse(parts[4]) ?? 0.0,
              gyroZ: double.tryParse(parts[5]) ?? 0.0,
              timestamp: DateTime.now(),
            );
            _controller.add(data);
          }
        } catch (e) {
          print('Error parsing UDP packet: $e');
        }
      }
    });
  }

  void stop() {
    _socket?.close();
    print('UDP Listener stopped');
  }
}
