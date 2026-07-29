import 'package:drift/drift.dart';
import '../database/app_database.dart' as db;
import '../models/activity.dart';

extension ActivityMapper on db.Activity {
  Activity toModel() {
    return Activity(
      id: id,
      name: name,
      point: point,
      done: done,
    );
  }
}

extension ActivityCompanionMapper on Activity {
  db.ActivitiesCompanion toCompanion() {
    return db.ActivitiesCompanion(
      id: Value(id),
      name: Value(name),
      point: Value(point),
      done: Value(done),
    );
  }
}