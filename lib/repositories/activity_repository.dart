import '../database/app_database.dart';

class ActivityRepository {
  final AppDatabase database;

  ActivityRepository(this.database);

  Future<List<Activity>> getAll() async {
    final rows = await database.getActivities();
    return rows.map((e) => e.toModel()).toList();
    // return database.select(database.activities).get();
  }

  Future<void> insert(ActivitiesCompanion activity) async {
    await database.into(database.activities).insert(activity);
  }

  Future<void> update(Activity activity) async {
    await database.update(database.activities).replace(activity);
  }

  Future<void> delete(String id) async {
    await (database.delete(
      database.activities,
    )..where((tbl) => tbl.id.equals(id))).go();
  }
}
