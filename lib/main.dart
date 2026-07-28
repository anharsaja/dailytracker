import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const OfflineAgendaApp());
}

class OfflineAgendaApp extends StatelessWidget {
  const OfflineAgendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Offline Agenda',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}