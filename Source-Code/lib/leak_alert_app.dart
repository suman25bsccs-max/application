import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'providers/leak_controller.dart';
import 'screens/leak_alert/leak_blueprint_screen.dart';
import 'screens/leak_alert/leak_dashboard_screen.dart';
import 'screens/leak_alert/leak_reports_screen.dart';
import 'screens/leak_alert/leak_sensors_screen.dart';
import 'screens/leak_alert/leak_settings_screen.dart';
import 'theme/leak_alert_theme.dart';
import 'widgets/responsive_shell.dart';

class LeakAlertApp extends StatefulWidget {
  const LeakAlertApp({super.key, this.controller});

  final LeakController? controller;

  @override
  State<LeakAlertApp> createState() => _LeakAlertAppState();
}

class _LeakAlertAppState extends State<LeakAlertApp> {
  late final LeakController _controller;
  late final bool _ownsController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? LeakController();
    _controller.load();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = [
      ResponsiveDestination(
        label: 'Dashboard',
        icon: Icons.dashboard_outlined,
        selectedIcon: Icons.dashboard,
        child: LeakDashboardScreen(
          controller: _controller,
          onReportLeak: () => _selectTab(3),
          onViewReports: () => _selectTab(3),
        ),
      ),
      ResponsiveDestination(
        label: 'Blueprint',
        icon: Icons.map_outlined,
        selectedIcon: Icons.map,
        child: LeakBlueprintScreen(controller: _controller),
      ),
      ResponsiveDestination(
        label: 'Sensors',
        icon: Icons.sensors_outlined,
        selectedIcon: Icons.sensors,
        child: LeakSensorsScreen(controller: _controller),
      ),
      ResponsiveDestination(
        label: 'Alerts',
        icon: Icons.notifications_outlined,
        selectedIcon: Icons.notifications,
        child: LeakReportsScreen(controller: _controller),
      ),
      ResponsiveDestination(
        label: 'Settings',
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings,
        child: LeakSettingsScreen(controller: _controller),
      ),
    ];

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final mode = switch (_controller.themeMode) {
          'light' => ThemeMode.light,
          'dark' => ThemeMode.dark,
          _ => ThemeMode.system,
        };
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: LeakAlertTheme.light,
          darkTheme: LeakAlertTheme.dark,
          themeMode: mode,
          home: ResponsiveShell(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _selectTab,
            destinations: destinations,
          ),
        );
      },
    );
  }
}
