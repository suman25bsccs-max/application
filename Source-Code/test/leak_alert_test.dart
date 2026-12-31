import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/leak_alert_app.dart';
import 'package:rainwater_calculator/providers/leak_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('LeakAlertApp renders mobile bottom navigation', (tester) async {
    final controller = LeakController();
    await tester.pumpWidget(LeakAlertApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('LeakAlert'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Report'), findsOneWidget);
    expect(find.text('Tips'), findsOneWidget);
  });

  testWidgets('LeakAlertApp switches to navigation rail on wide screens',
      (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = LeakController();
    await tester.pumpWidget(LeakAlertApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('LeakAlert'), findsOneWidget);
    expect(find.text('Report leak'), findsOneWidget);
  });
}
