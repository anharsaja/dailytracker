import 'package:flutter/material.dart';
import '../models/activity.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Activity> activities = [
    Activity(name: "Sholat Subuh", point: 10),
    Activity(name: "Olahraga", point: 15),
    Activity(name: "Bekerja", point: 20),
    Activity(name: "Nongkrong", point: -10),
    Activity(name: "Tidur Siang", point: -5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Tracker"),
      ),
      body: ListView.builder(
        itemCount: activities.length,
        itemBuilder: (context, index) {
          final activity = activities[index];

          return ListTile(
            leading: Icon(
              activity.point >= 0
                  ? Icons.check_circle
                  : Icons.cancel,
            ),
            title: Text(activity.name),
            subtitle: Text("${activity.point} Point"),
          );
        },
      ),
    );
  }
}