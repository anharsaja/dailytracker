import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {

  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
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
}
