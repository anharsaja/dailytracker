import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const DailyTracker());
}

class DailyTracker extends StatelessWidget {
  const DailyTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Tracker',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}