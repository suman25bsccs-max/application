import 'package:material_ui/material_ui.dart';

import '../../widgets/pulse_indicator.dart';

class LeakSensorsScreen extends StatelessWidget {
  const LeakSensorsScreen({super.key});

  static const _sensors = <Map<String, String>>[
    {'id': 'SN-101', 'room': 'Kitchen - Under Sink', 'status': 'Alert', 'battery': '88%'},
    {'id': 'SN-102', 'room': 'Bathroom - Shower Line', 'status': 'Online', 'battery': '94%'},
    {'id': 'SN-103', 'room': 'Laundry - Washer Drain', 'status': 'Online', 'battery': '76%'},
    {'id': 'SN-104', 'room': 'Garage - Main Valve', 'status': 'Online', 'battery': '91%'},
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            children: [
              Text(
                'Sensors',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Monitor connected leak detectors and battery health.',
                style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              for (final sensor in _sensors) ...[
                Builder(
                  builder: (context) {
                    final isAlert = sensor['status'] == 'Alert';
                    final badgeColor =
                        isAlert ? const Color(0xFFDC2626) : const Color(0xFF059669);
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.sensors_outlined, color: colors.primary),
                        ),
                        title: Text(
                          '${sensor['id']} • ${sensor['room']}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text('Battery: ${sensor['battery']}'),
                        trailing: Container(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PulseIndicator(
                                color: badgeColor,
                                size: 7,
                                active: isAlert,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                sensor['status']!,
                                style: TextStyle(
                                  color: badgeColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
