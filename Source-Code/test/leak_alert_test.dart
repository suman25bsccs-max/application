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
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Blueprint'), findsOneWidget);
    expect(find.text('Sensors'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('LeakAlertApp switches to navigation rail on wide screens',
      (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = LeakController();
    await tester.pumpWidget(LeakAlertApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('LeakAlert'), findsWidgets);
    expect(find.text('Smart Water Valve'), findsOneWidget);
    expect(find.text('ON'), findsOneWidget);
    expect(find.text('OFF'), findsOneWidget);
  });

  test('LeakController manages sensors, valve auto shut-off, and theme',
      () async {
    final controller = LeakController();
    await controller.load();

    // Add & remove sensor
    final initialCount = controller.sensors.length;
    await controller.addSensor(id: 'SN-999', floor: 'Ground', room: 'Kitchen');
    expect(controller.sensors.length, initialCount + 1);

    // Simulated leak automatically turns valve OFF when autoShutoff is enabled
    expect(controller.valveOpen, isTrue);
    await controller.setSensorStatus('SN-999', 'Warning');
    expect(controller.valveOpen, isFalse);

    // Reopen valve manually
    controller.setValveOpen(true);
    expect(controller.valveOpen, isTrue);

    await controller.removeSensor('SN-999');
    expect(controller.sensors.length, initialCount);

    // Theme mode persistence
    await controller.setThemeMode('dark');
    expect(controller.themeMode, 'dark');

    // Notification center mark all read
    controller.markAllAsRead();
    expect(controller.unreadCount, 0);
  });
}
