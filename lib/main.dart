import 'package:flutter/material.dart';
import 'package:platform_spasic_code/screens/battery_level_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Platform Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PlatformDemoScreen(),
    );
  }
}
