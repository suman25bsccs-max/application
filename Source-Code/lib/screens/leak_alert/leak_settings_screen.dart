import 'package:material_ui/material_ui.dart';

class LeakSettingsScreen extends StatefulWidget {
  const LeakSettingsScreen({super.key});

  @override
  State<LeakSettingsScreen> createState() => _LeakSettingsScreenState();
}

class _LeakSettingsScreenState extends State<LeakSettingsScreen> {
  bool _pushAlerts = true;
  bool _autoShutoff = false;
  bool _offlineBackup = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListView(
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
                'Manage alert notifications and monitoring preferences.',
                style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      value: _pushAlerts,
                      onChanged: (value) => setState(() => _pushAlerts = value),
                      title: const Text('Instant leak alerts'),
                      subtitle: const Text('Notify immediately when a sensor triggers.'),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      value: _autoShutoff,
                      onChanged: (value) => setState(() => _autoShutoff = value),
                      title: const Text('Auto shut-off valve'),
                      subtitle: const Text('Close the main valve on high-severity leaks.'),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      value: _offlineBackup,
                      onChanged: (value) => setState(() => _offlineBackup = value),
                      title: const Text('Offline local backup'),
                      subtitle: const Text('Keep leak logs saved locally on this device.'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
