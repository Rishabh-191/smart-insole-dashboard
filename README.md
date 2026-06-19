# Smart Insole Wearable - IoT Telemetry Dashboard

A high-performance Flutter dashboard designed for real-time biomechanical analysis of "Smart Insole" wearables. This application ingests 6-axis IMU data (Accelerometer & Gyroscope) via UDP at 100Hz to provide live gait analytics with sub-10ms latency.

## 🚀 Features

- **Real-time Telemetry**: 100Hz data ingestion over UDP Sockets.
- **Dynamic Waveform Visualization**: High-performance multi-axis line charts for accelerometer data.
- **Biomechanical Metrics**: Live calculation of step count, pronation index, and symmetry scores.
- **Hardware Integration**: Designed to pair with ESP32-based wearables.
- **Simulation Mode**: Built-in mock telemetry service for testing gait algorithms without physical hardware.
- **Sleek Dark UI**: Optimized for high-contrast visibility during athletic monitoring.

## 🛠 Tech Stack

- **Framework**: Flutter (Dart)
- **State Management**: Provider
- **Networking**: Raw UDP Sockets (Datagram)
- **Visuals**: FL Chart & Custom Painted Gauges
- **Hardware (Optional)**: ESP32 + MPU6050 (or similar IMU)

## 📦 Project Structure

```text
lib/
├── models/      # Data structures (ImuData)
├── providers/   # State management (IMU Telemetry logic)
├── services/    # Networking (UDP Listener) & Simulation
├── screens/     # UI Layouts
└── widgets/     # Modular UI components (Charts, Gauges, Cards)
```

## ⚙️ Setup & Hardware Connection

### Prerequisites
- Flutter SDK installed
- ESP32 + IMU sensor (for Live Mode)

### Hardware Config
The app listens for UDP packets on port `4242`. Ensure your hardware broadcasts CSV strings in the following format:
`accX,accY,accZ,gyroX,gyroY,gyroZ`

### Running the App
1. Clone the repository.
2. Run `flutter pub get`.
3. Launch on an Android/iOS device or emulator.
4. **Toggle Mode**: Long-press the "Step Count" section on the summary card to switch between **SIMULATED** and **HARDWARE LIVE** modes.

## 📈 Performance Optimizations
- **Throttled Rebuilds**: UI updates are throttled to ~33Hz to preserve CPU while maintaining smooth visuals.
- **Non-blocking I/O**: UDP ingestion runs asynchronously to prevent frame drops.
- **Memory Management**: History buffers are capped at 200 samples to ensure stable performance over long durations.

---
*Developed as part of a high-rate IoT telemetry research project (09/2024 – 10/2024).*
