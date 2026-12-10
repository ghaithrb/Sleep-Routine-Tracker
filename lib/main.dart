import 'package:flutter/widgets.dart';

import 'app.dart';
import 'core/database/app_database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();
  await database.ensureDefaults();
  await database.close();
  runApp(const SleepRoutineApp());
}
