import 'package:uuid/uuid.dart';

class Activity {
  final String id;
  String name;
  int point;
  bool done;

  Activity({
    String? id,
    required this.name,
    required this.point,
    this.done = false,
  }) : id = id ?? const Uuid().v4();
}