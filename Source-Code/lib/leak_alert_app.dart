import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'providers/leak_controller.dart';
import 'screens/leak_alert/leak_dashboard_screen.dart';
import 'screens/leak_alert/leak_report_form_screen.dart';
import 'screens/leak_alert/leak_reports_screen.dart';
import 'screens/leak_alert/leak_tips_screen.dart';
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
        label: 'Home',
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
        child: LeakDashboardScreen(
          controller: _controller,
          onReportLeak: () => _selectTab(2),
          onViewReports: () => _selectTab(1),
        ),
      ),
      ResponsiveDestination(
        label: 'Alerts',
        icon: Icons.notifications_outlined,
        selectedIcon: Icons.notifications,
        child: LeakReportsScreen(controller: _controller),
      ),
      ResponsiveDestination(
        label: 'Report',
        icon: Icons.add_alert_outlined,
        selectedIcon: Icons.add_alert,
        child: LeakReportFormScreen(
          controller: _controller,
          onSubmitted: () => _selectTab(1),
        ),
      ),
      const ResponsiveDestination(
        label: 'Tips',
        icon: Icons.menu_book_outlined,
        selectedIcon: Icons.menu_book,
        child: LeakTipsScreen(),
      ),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: LeakAlertTheme.light,
      darkTheme: LeakAlertTheme.dark,
      themeMode: ThemeMode.system,
      home: ResponsiveShell(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: destinations,
      ),
    );
  }
}
