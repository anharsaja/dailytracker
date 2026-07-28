import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../dialogs/add_activity_dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Activity> activities = [
    // Activity(name: "Sholat Subuh", point: 10),
    // Activity(name: "Olahraga", point: 15),
    // Activity(name: "Bekerja", point: 20),
    // Activity(name: "Nongkrong", point: -10),
    // Activity(name: "Tidur Siang", point: -5),
  ];

  List<Activity> get positiveActivities =>
      activities.where((e) => e.point > 0).toList();

  List<Activity> get negativeActivities =>
      activities.where((e) => e.point < 0).toList();

  Widget buildActivityList(List<Activity> list) {
    return Column(
      children: list.map((activity) {
        final index = activities.indexOf(activity);

        return ListTile(
          onTap: () => editActivity(index),
          onLongPress: () => deleteActivity(index),
          trailing: Checkbox(
            value: activity.done,
            onChanged: (value) {
              setState(() {
                activity.done = value!;
              });
            },
          ),
          title: Text(activity.name),
          subtitle: Text("${activity.point} Point"),
        );
      }).toList(),
    );
  }

  // add activity
  Future<void> addActivity() async {
    final Activity? activity = await showDialog<Activity>(
      context: context,
      builder: (_) => const AddActivityDialog(),
    );

    if (activity == null) return;

    setState(() {
      activities.add(activity);
      showMessage("Activity added");
    });
  }

  // edit activity
  Future<void> editActivity(int index) async {
    final Activity? result = await showDialog<Activity>(
      context: context,
      builder: (_) => AddActivityDialog(activity: activities[index]),
    );

    if (result == null) return;

    setState(() {
      activities[index] = result;
      showMessage("Activity updated");
    });
  }

  // delete activity
  Future<void> deleteActivity(int index) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Activity"),
          content: const Text("Are you sure you want to delete this activity?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (result == true) {
      setState(() {
        activities.removeAt(index);
        showMessage("Activity deleted");
      });
    }
  }

  double get progress {
    int total = 0;
    int current = 0;

    for (final activity in activities) {
      if (activity.point > 0) {
        total += activity.point;

        if (activity.done) {
          current += activity.point;
        }
      } else {
        if (activity.done) {
          current += activity.point;
        }
      }
    }

    // biar persentase bisa dibawah 0%
    // if (current < 0) current = 0;

    return total == 0 ? 0 : current / total;
  }

  Widget buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            "No activities yet",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            "Tap + to add your first activity.",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daily Tracker")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "${(progress * 100).toInt()}%",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: progress, minHeight: 10),
              ],
            ),
          ),

          Expanded(
            child: activities.isEmpty
                ? buildEmptyState()
                : ListView(
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "🟢 Positive Activities",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      buildActivityList(positiveActivities),

                      const SizedBox(height: 20),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "🔴 Negative Activities",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      buildActivityList(negativeActivities),
                    ],
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addActivity,
        child: const Icon(Icons.add),
      ),
    );
  }
}
