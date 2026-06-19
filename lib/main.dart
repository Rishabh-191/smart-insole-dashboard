import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/imu_telemetry_provider.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const SmartInsoleApp());
}

class SmartInsoleApp extends StatelessWidget {
  const SmartInsoleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ImuTelemetryProvider()),
      ],
      child: MaterialApp(
        title: 'Smart Insole Dashboard',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.black,
          useMaterial3: true,
          cardTheme: const CardThemeData(
            color: Color(0xFF1E1E1E),
          ),
          textTheme: const TextTheme(
            headlineMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        home: const DashboardScreen(),
      ),
    );
  }
}
