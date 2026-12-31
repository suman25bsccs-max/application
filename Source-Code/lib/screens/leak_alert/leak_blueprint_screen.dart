import 'package:material_ui/material_ui.dart';

class LeakBlueprintScreen extends StatefulWidget {
  const LeakBlueprintScreen({super.key});

  @override
  State<LeakBlueprintScreen> createState() => _LeakBlueprintScreenState();
}

class _LeakBlueprintScreenState extends State<LeakBlueprintScreen> {
  String _selectedZone = 'Kitchen';

  static const _zones = <Map<String, String>>[
    {'name': 'Kitchen', 'status': 'Warning', 'sensor': 'SN-101 • Under Sink'},
    {'name': 'Bathroom', 'status': 'Normal', 'sensor': 'SN-102 • Shower Line'},
    {'name': 'Laundry', 'status': 'Normal', 'sensor': 'SN-103 • Washer Drain'},
    {'name': 'Garage', 'status': 'Normal', 'sensor': 'SN-104 • Main Valve'},
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final active = _zones.firstWhere((z) => z['name'] == _selectedZone);
    final isWarning = active['status'] == 'Warning';

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            children: [
              Text(
                'House Blueprint',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Select a zone to inspect installed leak sensors and pipe status.',
                style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ground Floor Layout',
                        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 600 ? 2 : 1;
                          final tileWidth = columns == 1
                              ? constraints.maxWidth
                              : (constraints.maxWidth - 12) / 2;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: _zones.map((zone) {
                              final selected = zone['name'] == _selectedZone;
                              final warning = zone['status'] == 'Warning';
                              final accent =
                                  warning ? const Color(0xFFDC2626) : colors.primary;
                              return SizedBox(
                                width: tileWidth,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: () => setState(() => _selectedZone = zone['name']!),
                                  child: Container(
                                    padding: const EdgeInsets.all(18),
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? accent.withValues(alpha: 0.1)
                                          : colors.surface,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: selected
                                            ? accent
                                            : Theme.of(context).dividerColor,
                                        width: selected ? 1.8 : 1,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          warning
                                              ? Icons.warning_amber_rounded
                                              : Icons.check_circle_outline,
                                          color: accent,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                zone['name']!,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              Text(
                                                zone['sensor']!,
                                                style: textTheme.bodySmall?.copyWith(
                                                  color: colors.onSurfaceVariant,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(18),
                  leading: CircleAvatar(
                    backgroundColor: (isWarning
                            ? const Color(0xFFDC2626)
                            : const Color(0xFF059669))
                        .withValues(alpha: 0.12),
                    child: Icon(
                      Icons.sensors_outlined,
                      color: isWarning
                          ? const Color(0xFFDC2626)
                          : const Color(0xFF059669),
                    ),
                  ),
                  title: Text(
                    'Selected Zone: ${active['name']}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${active['sensor']} • Status: ${active['status']}'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
