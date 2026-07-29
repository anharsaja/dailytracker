import '../database/app_database.dart' as db;
import '../mappers/activity_mapper.dart';
import '../models/activity.dart';

class ActivityRepository {
  final db.AppDatabase database;

  ActivityRepository(this.database);

  Future<List<Activity>> getAll() async {
    final rows = await database.getActivities();

    return rows.map((e) => e.toModel()).toList();
  }

  Future<void> insert(Activity activity) async {
    await database.into(database.activities).insert(activity.toCompanion());
  }

  Future<void> update(Activity activity) async {
    await database.update(database.activities).replace(activity.toCompanion());
  }

  Future<void> delete(String id) async {
    await (database.delete(
      database.activities,
    )..where((tbl) => tbl.id.equals(id))).go();
  }
}
