import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class Profiles extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get displayName => text().withLength(min: 1, max: 80)();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class DailyHabits extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  IntColumn get iconCodePoint => integer()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
}

class HabitLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get habitId =>
      integer().references(DailyHabits, #id, onDelete: KeyAction.cascade)();
  TextColumn get dateKey => text().withLength(min: 10, max: 10)();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();

  @override
  List<String> get customConstraints => ['UNIQUE(habit_id, date_key)'];
}

class AppSettings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  BoolColumn get monitoringEnabled =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Profiles, DailyHabits, HabitLogs, AppSettings])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'sleep_routine_tracker'));

  @override
  int get schemaVersion => 1;

  Future<void> ensureDefaults() async {
    await into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(
        id: const Value(1),
        monitoringEnabled: const Value(false),
        updatedAt: DateTime.now(),
      ),
    );

    final profile = await (select(
      profiles,
    )..where((row) => row.id.equals(1))).getSingleOrNull();
    if (profile == null) {
      await into(profiles).insert(
        ProfilesCompanion.insert(
          displayName: 'Alex',
          updatedAt: DateTime.now(),
        ),
      );
    }

    final count =
        await (select(dailyHabits)..where((row) => row.isActive.equals(true)))
            .get()
            .then((rows) => rows.length);
    if (count == 0) {
      await batch((batch) {
        batch.insertAll(dailyHabits, [
          DailyHabitsCompanion.insert(
            title: 'Drink water',
            iconCodePoint: 0xe798,
            createdAt: DateTime.now(),
          ),
          DailyHabitsCompanion.insert(
            title: 'Read',
            iconCodePoint: 0xe80b,
            createdAt: DateTime.now(),
          ),
          DailyHabitsCompanion.insert(
            title: 'Wind-down',
            iconCodePoint: 0xea47,
            createdAt: DateTime.now(),
          ),
        ]);
      });
    }
  }

  Stream<List<DailyHabit>> watchActiveHabits() {
    return (select(dailyHabits)
          ..where((row) => row.isActive.equals(true))
          ..orderBy([(row) => OrderingTerm.asc(row.id)]))
        .watch();
  }

  Future<List<HabitLog>> logsForDate(String dateKey) {
    return (select(
      habitLogs,
    )..where((row) => row.dateKey.equals(dateKey))).get();
  }

  Future<void> setHabitCompleted(
    int habitId,
    String dateKey,
    bool completed,
  ) async {
    final existing =
        await (select(habitLogs)..where(
              (row) =>
                  row.habitId.equals(habitId) & row.dateKey.equals(dateKey),
            ))
            .getSingleOrNull();

    if (existing == null) {
      await into(habitLogs).insert(
        HabitLogsCompanion.insert(
          habitId: habitId,
          dateKey: dateKey,
          completed: Value(completed),
        ),
      );
    } else {
      await (update(habitLogs)..where((row) => row.id.equals(existing.id)))
          .write(HabitLogsCompanion(completed: Value(completed)));
    }
  }

  Future<int> activeHabitCount() async {
    final rows = await (select(
      dailyHabits,
    )..where((row) => row.isActive.equals(true))).get();
    return rows.length;
  }

  Future<List<HabitLog>> historyForHabit(int habitId, {int limit = 30}) {
    return (select(habitLogs)
          ..where((row) => row.habitId.equals(habitId))
          ..orderBy([(row) => OrderingTerm.desc(row.dateKey)])
          ..limit(limit))
        .get();
  }

  Future<void> deleteHabit(int habitId) async {
    await (update(dailyHabits)..where((row) => row.id.equals(habitId))).write(
      const DailyHabitsCompanion(isActive: Value(false)),
    );
  }

  Future<void> addHabit(String title, int iconCodePoint) async {
    await into(dailyHabits).insert(
      DailyHabitsCompanion.insert(
        title: title,
        iconCodePoint: iconCodePoint,
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<Profile?> profile() {
    return (select(
      profiles,
    )..where((row) => row.id.equals(1))).getSingleOrNull();
  }

  Future<void> saveProfile(String displayName) async {
    await into(profiles).insertOnConflictUpdate(
      ProfilesCompanion.insert(
        id: const Value(1),
        displayName: displayName,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<AppSetting?> settings() {
    return (select(
      appSettings,
    )..where((row) => row.id.equals(1))).getSingleOrNull();
  }

  Future<void> setMonitoringEnabled(bool enabled) async {
    await into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(
        id: const Value(1),
        monitoringEnabled: Value(enabled),
        updatedAt: DateTime.now(),
      ),
    );
  }
}
