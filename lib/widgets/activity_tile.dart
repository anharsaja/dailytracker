import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityTile extends StatelessWidget {
  final Activity activity;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final ValueChanged<bool?> onChanged;

  const ActivityTile({
    super.key,
    required this.activity,
    required this.onTap,
    required this.onLongPress,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      onLongPress: onLongPress,
      trailing: Checkbox(
        value: activity.done,
        onChanged: onChanged,
      ),
      title: Text(activity.name),
      subtitle: Text("${activity.point} Point"),
    );
  }
}