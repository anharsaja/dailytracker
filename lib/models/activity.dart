class Activity {
  String name;
  int point;
  bool done;

  Activity({
    required this.name,
    required this.point,
    this.done = false,
  });
}