import 'package:material_ui/material_ui.dart';

import '../../models/leak_report.dart';
import '../../providers/leak_controller.dart';
import '../../widgets/animated_tap.dart';
import '../../widgets/pulse_indicator.dart';

class LeakSensorsScreen extends StatefulWidget {
  const LeakSensorsScreen({super.key, required this.controller});

  final LeakController controller;

  @override
  State<LeakSensorsScreen> createState() => _LeakSensorsScreenState();
}

class _LeakSensorsScreenState extends State<LeakSensorsScreen> {
  static const _floorRooms = <String, List<String>>{
    'Ground': ['Living Room', 'Kitchen', 'Hallway', 'Bathroom', 'Utility Room'],
    'First': ['Bedroom 1', 'Bathroom', 'Bedroom 2', 'Landing', 'Utility Room'],
    'Second': ['Living Room', 'Bedroom 3', 'Utility Room', 'Bathroom', 'Terrace'],
  };

  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _floorFilter = 'All';
  String _roomFilter = 'All';
  String _statusFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<String> get _availableRooms {
    if (_floorFilter != 'All') {
      return ['All', ..._floorRooms[_floorFilter]!];
    }
    final unique = <String>{};
    for (final rooms in _floorRooms.values) {
      unique.addAll(rooms);
    }
    return ['All', ...unique];
  }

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
                        .map((room) => DropdownMenuItem(value: room, child: Text(room)))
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
                      'floor': selectedFloor,
                      'room': selectedRoom,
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
    widget.controller.addSensor(
      id: installed['id']!,
      floor: installed['floor']!,
      room: installed['room']!,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Installed ${installed['id']} in ${installed['floor']} • ${installed['room']}.',
        ),
      ),
    );
  }

  void _showInstantLeakAlert(Map<String, String> sensor, DateTime detectedAt) {
    final hh = detectedAt.hour.toString().padLeft(2, '0');
    final mm = detectedAt.minute.toString().padLeft(2, '0');
    final ss = detectedAt.second.toString().padLeft(2, '0');
    final timeLabel = '$hh:$mm:$ss';

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Row(
          children: [
            const PulseIndicator(color: Color(0xFFDC2626), size: 9),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'LEAK DETECTED!',
                style: TextStyle(
                  color: Color(0xFFDC2626),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sensor Name: ${sensor['id']}',
                style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text('Room: ${sensor['room']}'),
            const SizedBox(height: 6),
            Text('Floor: ${sensor['floor']} Floor'),
            const SizedBox(height: 6),
            Text('Detection Time: $timeLabel'),
          ],
        ),
        actions: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
            ),
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Acknowledge'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmRemoveSensor(Map<String, String> sensor) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove Sensor?'),
        content: Text(
          'Remove ${sensor['id']} from ${sensor['floor']} • ${sensor['room']}? '
          'The blueprint will update immediately.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    widget.controller.removeSensor(sensor['id']!);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Removed ${sensor['id']}. Blueprint updated.')),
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
          child: ListenableBuilder(
            listenable: widget.controller,
            builder: (context, _) {
              final allSensors = widget.controller.sensors;
              final query = _searchQuery.trim().toLowerCase();
              final sensors = allSensors.where((sensor) {
                final matchesQuery = query.isEmpty ||
                    (sensor['id'] ?? '').toLowerCase().contains(query) ||
                    (sensor['room'] ?? '').toLowerCase().contains(query) ||
                    (sensor['floor'] ?? '').toLowerCase().contains(query);
                final matchesFloor =
                    _floorFilter == 'All' || sensor['floor'] == _floorFilter;
                final matchesRoom =
                    _roomFilter == 'All' || sensor['room'] == _roomFilter;
                final statusLabel =
                    sensor['status'] == 'Warning' ? 'Alert' : 'Online';
                final matchesStatus =
                    _statusFilter == 'All' || statusLabel == _statusFilter;
                return matchesQuery &&
                    matchesFloor &&
                    matchesRoom &&
                    matchesStatus;
              }).toList();
              final hasFilters = _searchQuery.isNotEmpty ||
                  _floorFilter != 'All' ||
                  _roomFilter != 'All' ||
                  _statusFilter != 'All';
              return ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      Column(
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
                            'Monitor, install, or remove leak detectors.',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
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
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          TextField(
                            controller: _searchController,
                            onChanged: (value) =>
                                setState(() => _searchQuery = value),
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.search),
                              hintText: 'Search by sensor ID, room, or floor...',
                              border: const OutlineInputBorder(),
                              isDense: true,
                              suffixIcon: _searchQuery.isEmpty
                                  ? null
                                  : IconButton(
                                      icon: const Icon(Icons.clear),
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() => _searchQuery = '');
                                      },
                                    ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              SizedBox(
                                width: 160,
                                child: DropdownButtonFormField<String>(
                                  initialValue: _floorFilter,
                                  decoration: const InputDecoration(
                                    labelText: 'Floor',
                                    border: OutlineInputBorder(),
                                    isDense: true,
                                  ),
                                  items: ['All', ..._floorRooms.keys]
                                      .map(
                                        (floor) => DropdownMenuItem(
                                          value: floor,
                                          child: Text(
                                            floor == 'All'
                                                ? 'All Floors'
                                                : '$floor Floor',
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    if (value == null) return;
                                    setState(() {
                                      _floorFilter = value;
                                      _roomFilter = 'All';
                                    });
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 180,
                                child: DropdownButtonFormField<String>(
                                  initialValue: _roomFilter,
                                  decoration: const InputDecoration(
                                    labelText: 'Room',
                                    border: OutlineInputBorder(),
                                    isDense: true,
                                  ),
                                  items: _availableRooms
                                      .map(
                                        (room) => DropdownMenuItem(
                                          value: room,
                                          child: Text(
                                            room == 'All' ? 'All Rooms' : room,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() => _roomFilter = value);
                                    }
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 150,
                                child: DropdownButtonFormField<String>(
                                  initialValue: _statusFilter,
                                  decoration: const InputDecoration(
                                    labelText: 'Status',
                                    border: OutlineInputBorder(),
                                    isDense: true,
                                  ),
                                  items: const ['All', 'Online', 'Alert']
                                      .map(
                                        (status) => DropdownMenuItem(
                                          value: status,
                                          child: Text(
                                            status == 'All'
                                                ? 'All Statuses'
                                                : status,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() => _statusFilter = value);
                                    }
                                  },
                                ),
                              ),
                              if (hasFilters)
                                TextButton.icon(
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _searchQuery = '';
                                      _floorFilter = 'All';
                                      _roomFilter = 'All';
                                      _statusFilter = 'All';
                                    });
                                  },
                                  icon: const Icon(Icons.filter_alt_off_outlined),
                                  label: const Text('Clear'),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (sensors.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Center(
                          child: Text(
                            hasFilters
                                ? 'No sensors match your search or filters.'
                                : 'No sensors installed.',
                          ),
                        ),
                      ),
                    )
                  else
                    for (final sensor in sensors) ...[
                      Builder(
                        builder: (context) {
                          final isWarning = sensor['status'] == 'Warning';
                          final badgeColor = isWarning
                              ? const Color(0xFFDC2626)
                              : const Color(0xFF059669);
                          return Card(
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16),
                              leading: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: colors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.sensors_outlined,
                                  color: colors.primary,
                                ),
                              ),
                              title: Text(
                                '${sensor['id']} • ${sensor['floor']} • ${sensor['room']}',
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                              subtitle: Text('Battery: ${sensor['battery']}'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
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
                                          active: isWarning,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          isWarning ? 'Alert' : 'Online',
                                          style: TextStyle(
                                            color: badgeColor,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  IconButton(
                                    tooltip: isWarning
                                        ? 'Clear test leak'
                                        : 'Test leak',
                                    icon: Icon(
                                      isWarning
                                          ? Icons.restart_alt_rounded
                                          : Icons.water_damage_outlined,
                                      color: isWarning
                                          ? const Color(0xFF059669)
                                          : const Color(0xFFDC2626),
                                    ),
                                    onPressed: () {
                                      final nextStatus =
                                          isWarning ? 'Normal' : 'Warning';
                                      widget.controller.setSensorStatus(
                                        sensor['id']!,
                                        nextStatus,
                                      );
                                      if (!isWarning) {
                                        final now = DateTime.now();
                                        widget.controller.addReport(
                                          title: 'Leak at ${sensor['id']}',
                                          location:
                                              '${sensor['floor']} Floor • ${sensor['room']}',
                                          description:
                                              'Instant sensor alert triggered at ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}.',
                                          severity: LeakSeverity.high,
                                        );
                                        _showInstantLeakAlert(sensor, now);
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              '${sensor['id']} reset to Normal.',
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  IconButton(
                                    tooltip: 'Remove sensor',
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Color(0xFFDC2626),
                                    ),
                                    onPressed: () => _confirmRemoveSensor(sensor),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                    ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
