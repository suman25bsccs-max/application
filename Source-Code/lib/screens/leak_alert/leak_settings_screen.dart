import 'package:material_ui/material_ui.dart';

import '../../core/app_constants.dart';
import '../../providers/leak_controller.dart';

class LeakSettingsScreen extends StatelessWidget {
  const LeakSettingsScreen({super.key, required this.controller});

  final LeakController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListenableBuilder(
            listenable: controller,
            builder: (context, _) {
              return ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                children: [
                  Text(
                    'Settings',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Customize theme, notification preferences, and app info.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Theme Selector
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Appearance',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            secondary: Icon(
                              controller.themeMode == 'dark'
                                  ? Icons.dark_mode
                                  : Icons.light_mode,
                              color: colors.primary,
                            ),
                            title: const Text('Dark mode'),
                            subtitle: Text(
                              controller.themeMode == 'dark'
                                  ? 'Dark theme active (saved locally)'
                                  : 'Light theme active (saved locally)',
                            ),
                            value: controller.themeMode == 'dark',
                            onChanged: (isDark) {
                              controller.setThemeMode(isDark ? 'dark' : 'light');
                            },
                          ),
                          const Divider(height: 12),
                          SegmentedButton<String>(
                            segments: const [
                              ButtonSegment(
                                value: 'system',
                                label: Text('System'),
                                icon: Icon(Icons.brightness_auto_outlined),
                              ),
                              ButtonSegment(
                                value: 'light',
                                label: Text('Light'),
                                icon: Icon(Icons.light_mode_outlined),
                              ),
                              ButtonSegment(
                                value: 'dark',
                                label: Text('Dark'),
                                icon: Icon(Icons.dark_mode_outlined),
                              ),
                            ],
                            selected: {controller.themeMode},
                            onSelectionChanged: (values) {
                              controller.setThemeMode(values.first);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Notification & Valve Preferences
                  Card(
                    child: Column(
                      children: [
                        SwitchListTile(
                          value: controller.pushAlerts,
                          onChanged: controller.setPushAlerts,
                          title: const Text('Instant leak alerts'),
                          subtitle: const Text(
                            'Show immediate alerts when a sensor detects a leak.',
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          value: controller.autoShutoff,
                          onChanged: controller.setAutoShutoff,
                          title: const Text('Auto shut-off valve'),
                          subtitle: const Text(
                            'Automatically close the water valve on leak detection.',
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          value: controller.offlineBackup,
                          onChanged: controller.setOfflineBackup,
                          title: const Text('Offline local backup'),
                          subtitle: const Text(
                            'Save sensor changes locally using SharedPreferences.',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Basic App Information
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.water_drop_outlined, color: colors.primary),
                          title: const Text(
                            AppConstants.appName,
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: const Text(AppConstants.appTagline),
                        ),
                        const Divider(height: 1),
                        const ListTile(
                          leading: Icon(Icons.info_outline),
                          title: Text('Version'),
                          trailing: Text('1.0.0'),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.storage_outlined),
                          title: const Text('Local Data'),
                          subtitle: Text(
                            '${controller.sensors.length} sensors • ${controller.reports.length} alerts stored',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
