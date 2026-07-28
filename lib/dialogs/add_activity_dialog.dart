import 'package:flutter/material.dart';
import '../models/activity.dart';

class AddActivityDialog extends StatefulWidget {
  final Activity? activity;

  const AddActivityDialog({super.key, this.activity});

  @override
  State<AddActivityDialog> createState() => _AddActivityDialogState();
}

class _AddActivityDialogState extends State<AddActivityDialog> {
  final nameController = TextEditingController();
  final pointController = TextEditingController();
  bool isPositive = true;

  @override
  void initState() {
    super.initState();

    if (widget.activity != null) {
      nameController.text = widget.activity!.name;
      pointController.text = widget.activity!.point.abs().toString();
      isPositive = widget.activity!.point >= 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add Activity"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Activity Name"),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: pointController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Point"),
            ),

            const SizedBox(height: 12),

            SwitchListTile(
              value: isPositive,
              title: const Text("Positive Activity"),
              onChanged: (value) {
                setState(() {
                  isPositive = value;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        FilledButton(
          onPressed: () {
            final point = int.tryParse(pointController.text) ?? 0;

            Navigator.pop(
              context,
              Activity(
                name: nameController.text,
                point: isPositive ? point : -point,
              ),
            );
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
