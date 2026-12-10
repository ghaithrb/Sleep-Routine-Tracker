import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database/app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final habitsProvider = StreamProvider<List<DailyHabit>>((ref) {
  return ref.watch(appDatabaseProvider).watchActiveHabits();
});

final profileProvider = FutureProvider<Profile?>((ref) async {
  return ref.watch(appDatabaseProvider).profile();
});

final settingsProvider = FutureProvider<AppSetting?>((ref) async {
  return ref.watch(appDatabaseProvider).settings();
});
