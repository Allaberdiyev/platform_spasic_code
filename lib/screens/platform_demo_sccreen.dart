import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PlatformDemoScreen extends StatefulWidget {
  const PlatformDemoScreen({super.key});

  @override
  State<PlatformDemoScreen> createState() => _PlatformDemoScreenState();
}

class _PlatformDemoScreenState extends State<PlatformDemoScreen> {
  static const platform = MethodChannel("demo/platform");

  String _batteryLevel = "Unknown";
  String _volumeLevel = "Unknown";

  Future<void> _getBatteryLevel() async {
    try {
      final int result = await platform.invokeMethod("getBatteryLevel");
      setState(() {
        _batteryLevel = "$result %";
      });
    } on PlatformException catch (e) {
      setState(() {
        _batteryLevel = "Xatolik: ${e.message}";
      });
    }
  }

  Future<void> _getVolumeLevel() async {
    try {
      final int result = await platform.invokeMethod("getVolumeLevel");
      setState(() {
        _volumeLevel = "$result %";
      });
    } on PlatformException catch (e) {
      setState(() {
        _volumeLevel = "Xatolik: ${e.message}";
      });
    }
  }

  Future<void> _vibratePhone() async {
    try {
      await platform.invokeMethod("vibrate");
    } on PlatformException catch (e) {
      debugPrint("Vibrate error: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Platform Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Battery: $_batteryLevel",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text("Volume: $_volumeLevel", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _getBatteryLevel,
              child: const Text("🔋 Battery darajasini olish"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _getVolumeLevel,
              child: const Text("🔊 Volume darajasini olish"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _vibratePhone,
              child: const Text("📳 Vibrate"),
            ),
          ],
        ),
      ),
    );
  }
}
