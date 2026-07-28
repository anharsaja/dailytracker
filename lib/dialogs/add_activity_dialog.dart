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
  final _formKey = GlobalKey<FormState>();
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
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Activity Name"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Activity name is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: pointController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Point"),
                validator: (value) {
                  final point = int.tryParse(value ?? "");
                  

                  if (point == null) {
                    return "Point must be a number";
                  }

                  if ( point <= 0) {
                    return "Point must be greater than 0";
                  }

                  return null;
                },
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }

            final point = int.parse(pointController.text);

            Navigator.pop(
              context,
              Activity(
                name: nameController.text.trim(),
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
