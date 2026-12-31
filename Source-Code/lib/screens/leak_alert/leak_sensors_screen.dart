import 'package:material_ui/material_ui.dart';

import '../../widgets/animated_tap.dart';
import '../../widgets/pulse_indicator.dart';

class LeakSensorsScreen extends StatefulWidget {
  const LeakSensorsScreen({super.key});

  @override
  State<LeakSensorsScreen> createState() => _LeakSensorsScreenState();
}

class _LeakSensorsScreenState extends State<LeakSensorsScreen> {
  static const _floorRooms = <String, List<String>>{
    'Ground': ['Living Room', 'Kitchen', 'Hallway', 'Bathroom', 'Utility Room'],
    'First': ['Bedroom 1', 'Bathroom', 'Bedroom 2', 'Landing', 'Utility Room'],
    'Second': ['Living Room', 'Bedroom 3', 'Utility Room', 'Bathroom', 'Terrace'],
  };

  final List<Map<String, String>> _sensors = [
    {'id': 'SN-101', 'room': 'Ground • Kitchen', 'status': 'Alert', 'battery': '88%'},
    {'id': 'SN-102', 'room': 'Ground • Bathroom', 'status': 'Online', 'battery': '94%'},
    {'id': 'SN-201', 'room': 'First • Utility Room', 'status': 'Online', 'battery': '76%'},
    {'id': 'SN-301', 'room': 'Second • Terrace', 'status': 'Online', 'battery': '91%'},
  ];

  Future<void> _showAddSensorDialog() async {
    String selectedFloor = 'Ground';
    String selectedRoom = _floorRooms[selectedFloor]!.first;
    final nameController = TextEditingController();

    final installed = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final rooms = _floorRooms[selectedFloor]!;
            return AlertDialog(
              title: const Text('Install New Sensor'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: selectedFloor,
                    decoration: const InputDecoration(
                      labelText: 'Floor',
                      border: OutlineInputBorder(),
                    ),
                    items: _floorRooms.keys
                        .map(
                          (floor) => DropdownMenuItem(
                            value: floor,
                            child: Text('$floor Floor'),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      setDialogState(() {
                        selectedFloor = value;
                        selectedRoom = _floorRooms[value]!.first;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: selectedRoom,
                    decoration: const InputDecoration(
                      labelText: 'Room',
                      border: OutlineInputBorder(),
                    ),
                    items: rooms
                        .map(
                          (room) => DropdownMenuItem(
                            value: room,
                            child: Text(room),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() => selectedRoom = value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Sensor Name',
                      hintText: 'e.g., SN-106 Sink Sensor',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    if (name.isEmpty) return;
                    Navigator.of(dialogContext).pop({
                      'id': name,
                      'room': '$selectedFloor • $selectedRoom',
                      'status': 'Online',
                      'battery': '100%',
                    });
                  },
                  child: const Text('Install'),
                ),
              ],
            );
          },
        );
      },
    );

    nameController.dispose();

    if (installed == null || !mounted) return;
    setState(() => _sensors.insert(0, installed));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Installed ${installed['id']} in ${installed['room']}.'),
      ),
    );
  }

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
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                          'Monitor connected leak detectors and install new sensors.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedTap(
                    child: FilledButton.icon(
                      onPressed: _showAddSensorDialog,
                      icon: const Icon(Icons.add_circle_outline, size: 18),
                      label: const Text('Add Sensor'),
                    ),
                  ),
                ],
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
