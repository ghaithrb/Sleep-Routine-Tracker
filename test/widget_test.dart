import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:sleep_routine_tracker/app.dart';
import 'package:sleep_routine_tracker/core/theme/app_theme.dart';
import 'package:sleep_routine_tracker/features/dashboard/presentation/dashboard_screen.dart';

void main() {
  testWidgets('Onboarding starts the application', (tester) async {
    await tester.pumpWidget(const SleepRoutineApp());
    await tester.pumpAndSettle();

    expect(find.text('Understand your sleep'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('Bottom navigation changes dashboard pages', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: buildAppTheme(),
          home: const DashboardScreen(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Today'), findsWidgets);

    await tester.tap(find.text('Sleep'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Sleep'), findsWidgets);

    await tester.tap(find.text('Routines'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Routines'), findsWidgets);

    await tester.tap(find.text('Insights'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text(
        'Weekly and monthly insights will appear after local sleep and routine data are available.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Today'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Today'), findsWidgets);
  });
}
