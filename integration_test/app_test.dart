import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sleep_routine_tracker/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('onboarding and dashboard flow', (tester) async {
    await tester.pumpWidget(const SleepRoutineApp());
    await tester.pumpAndSettle();

    expect(find.text('Understand your sleep'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Build calmer routines'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Private by default'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();

    expect(find.text('Good evening, Alex'), findsOneWidget);
    expect(find.text('LAST ESTIMATED SLEEP'), findsOneWidget);
    expect(find.text('Monitoring not enabled'), findsOneWidget);
    expect(find.text('Today’s habits'), findsOneWidget);
    expect(find.text('Drink water'), findsOneWidget);
    expect(find.text('Read'), findsOneWidget);
    expect(find.text('Wind-down'), findsOneWidget);
  });
}
