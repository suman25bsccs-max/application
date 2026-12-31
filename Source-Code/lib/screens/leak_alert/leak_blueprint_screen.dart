import 'package:material_ui/material_ui.dart';

import '../../providers/leak_controller.dart';
import '../../widgets/pulse_indicator.dart';

class _BlueprintRoom {
  const _BlueprintRoom({
    required this.name,
    required this.sensor,
    required this.status,
    required this.flex,
  });

  final String name;
  final String sensor;
  final String status; // 'Normal' | 'Warning'
  final int flex;
}

class LeakBlueprintScreen extends StatefulWidget {
  const LeakBlueprintScreen({super.key, required this.controller});

  final LeakController controller;

  @override
  State<LeakBlueprintScreen> createState() => _LeakBlueprintScreenState();
}

class _LeakBlueprintScreenState extends State<LeakBlueprintScreen> {
  static const _floors = <String, List<List<_BlueprintRoom>>>{
    'Ground': [
      [
        _BlueprintRoom(name: 'Living Room', sensor: 'SN-101', status: 'Normal', flex: 3),
        _BlueprintRoom(name: 'Kitchen', sensor: 'SN-102', status: 'Warning', flex: 2),
      ],
      [
        _BlueprintRoom(name: 'Hallway', sensor: 'SN-103', status: 'Normal', flex: 2),
        _BlueprintRoom(name: 'Bathroom', sensor: 'SN-104', status: 'Normal', flex: 1),
        _BlueprintRoom(name: 'Utility Room', sensor: 'SN-105', status: 'Normal', flex: 2),
      ],
    ],
    'First': [
      [
        _BlueprintRoom(name: 'Bedroom 1', sensor: 'SN-201', status: 'Normal', flex: 3),
        _BlueprintRoom(name: 'Bathroom', sensor: 'SN-202', status: 'Normal', flex: 2),
      ],
      [
        _BlueprintRoom(name: 'Bedroom 2', sensor: 'SN-203', status: 'Normal', flex: 2),
        _BlueprintRoom(name: 'Landing', sensor: 'SN-204', status: 'Normal', flex: 1),
        _BlueprintRoom(name: 'Utility Room', sensor: 'SN-205', status: 'Normal', flex: 2),
      ],
    ],
    'Second': [
      [
        _BlueprintRoom(name: 'Living Room', sensor: 'SN-301', status: 'Normal', flex: 3),
        _BlueprintRoom(name: 'Bedroom 3', sensor: 'SN-302', status: 'Normal', flex: 2),
      ],
      [
        _BlueprintRoom(name: 'Utility Room', sensor: 'SN-303', status: 'Normal', flex: 2),
        _BlueprintRoom(name: 'Bathroom', sensor: 'SN-304', status: 'Normal', flex: 1),
        _BlueprintRoom(name: 'Terrace', sensor: 'SN-305', status: 'Normal', flex: 2),
      ],
    ],
  };

  static const _floorNames = ['Ground', 'First', 'Second'];
  int _selectedTabIndex = 0;
  String _selectedFloor = 'Ground';
  String _selectedRoomName = 'Kitchen';

  void _showSensorDetailsSheet({
    required BuildContext context,
    required _BlueprintRoom room,
    required String floor,
  }) {
    final warning = room.status == 'Warning';
    final offline = room.status == 'Unmonitored' || room.status == 'Offline';
    final statusColor = warning
        ? const Color(0xFFDC2626)
        : offline
            ? const Color(0xFF64748B)
            : const Color(0xFF059669);
    final lastActivity = warning
        ? '1 min ago (Leak detected)'
        : offline
            ? 'No recent activity'
            : 'Just now';

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final textTheme = Theme.of(sheetContext).textTheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: statusColor.withValues(alpha: 0.12),
                    child: PulseIndicator(
                      color: statusColor,
                      size: 8,
                      active: !offline,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Sensor Details',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      room.status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              Wrap(
                spacing: 28,
                runSpacing: 14,
                children: [
                  _DetailItem(label: 'Sensor ID', value: room.sensor),
                  _DetailItem(label: 'Room', value: room.name),
                  _DetailItem(label: 'Floor', value: '$floor Floor'),
                  _DetailItem(label: 'Status', value: room.status),
                  _DetailItem(label: 'Last Activity', value: lastActivity),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  _BlueprintRoom get _selectedRoom {
    final rows = _floors[_selectedFloor]!;
    for (final row in rows) {
      for (final room in row) {
        if (room.name == _selectedRoomName) return room;
      }
    }
    return rows.first.first;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final rows = _floors[_selectedFloor]!;
        final baseActive = _selectedRoom;
        final roomSensors =
            widget.controller.sensorsForRoom(_selectedFloor, baseActive.name);
        final activeSensorLabel = roomSensors.isEmpty
            ? 'No sensor'
            : roomSensors.map((s) => s['id']!).join(', ');
        final activeStatus = roomSensors.isEmpty
            ? 'Unmonitored'
            : roomSensors.any((s) => s['status'] == 'Warning')
                ? 'Warning'
                : 'Normal';
        final active = _BlueprintRoom(
          name: baseActive.name,
          sensor: activeSensorLabel,
          status: activeStatus,
          flex: baseActive.flex,
        );
        final isWarning = active.status == 'Warning';
        final statusColor = isWarning
            ? const Color(0xFFDC2626)
            : active.status == 'Unmonitored'
                ? const Color(0xFF64748B)
                : const Color(0xFF059669);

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
                '2D top-view floor plan. Switch floors and tap a room to inspect its sensor.',
                style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 16),

              // Clickable Floor Tabs
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: DefaultTabController(
                    length: _floorNames.length,
                    initialIndex: _selectedTabIndex,
                    child: TabBar(
                      onTap: (index) {
                        final floor = _floorNames[index];
                        setState(() {
                          _selectedTabIndex = index;
                          _selectedFloor = floor;
                          _selectedRoomName = _floors[floor]!.first.first.name;
                        });
                      },
                      dividerColor: Colors.transparent,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: Colors.white,
                      unselectedLabelColor: colors.primary,
                      indicator: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      tabs: const [
                        Tab(text: 'Ground Floor'),
                        Tab(text: 'First Floor'),
                        Tab(text: 'Second Floor'),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 2D Top-View Blueprint Canvas
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '$_selectedFloor Floor — Top View',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            'Scale 1:100',
                            style: textTheme.labelSmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: Container(
                          key: ValueKey<String>(_selectedFloor),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F2D59),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFF60A5FA),
                              width: 2.5,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CustomPaint(
                              painter: _BlueprintGridPainter(),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  children: [
                                    for (var r = 0; r < rows.length; r++) ...[
                                      if (r > 0) const SizedBox(height: 10),
                                      SizedBox(
                                        height: 128,
                                        child: Row(
                                          children: [
                                            for (var c = 0; c < rows[r].length; c++) ...[
                                              if (c > 0) const SizedBox(width: 10),
                                              Expanded(
                                                flex: rows[r][c].flex,
                                                child: Builder(
                                                  builder: (context) {
                                                    final cellRoom = rows[r][c];
                                                    final liveSensors = widget.controller
                                                        .sensorsForRoom(
                                                      _selectedFloor,
                                                      cellRoom.name,
                                                    );
                                                    final liveRoom = _BlueprintRoom(
                                                      name: cellRoom.name,
                                                      sensor: liveSensors.isEmpty
                                                          ? 'No sensor'
                                                          : liveSensors
                                                              .map((s) => s['id']!)
                                                              .join(', '),
                                                      status: liveSensors.isEmpty
                                                          ? 'Unmonitored'
                                                          : liveSensors.any(
                                                              (s) =>
                                                                  s['status'] ==
                                                                  'Warning',
                                                            )
                                                              ? 'Warning'
                                                              : 'Normal',
                                                      flex: cellRoom.flex,
                                                    );
                                                    return _RoomBox(
                                                      room: liveRoom,
                                                      selected:
                                                          cellRoom.name == active.name,
                                                      showTopWindow: r == 0,
                                                      showBottomDoor: r == 0 || c == 0,
                                                      onTap: () => setState(
                                                        () => _selectedRoomName =
                                                            cellRoom.name,
                                                      ),
                                                      onSensorTap: () {
                                                        setState(
                                                          () => _selectedRoomName =
                                                              cellRoom.name,
                                                        );
                                                        _showSensorDetailsSheet(
                                                          context: context,
                                                          room: liveRoom,
                                                          floor: _selectedFloor,
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Selected Room Details
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: statusColor.withValues(alpha: 0.12),
                            child: PulseIndicator(
                              color: statusColor,
                              size: 8,
                              active: isWarning,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  active.name,
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  '$_selectedFloor Floor',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              active.status,
                              style: TextStyle(
                                color: statusColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Wrap(
                        spacing: 24,
                        runSpacing: 12,
                        children: [
                          _DetailItem(label: 'Room', value: active.name),
                          _DetailItem(label: 'Floor', value: '$_selectedFloor Floor'),
                          _DetailItem(label: 'Installed Sensor', value: active.sensor),
                          _DetailItem(label: 'Sensor Status', value: active.status),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
      },
    );
  }
}

class _BlueprintGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF60A5FA).withValues(alpha: 0.16)
      ..strokeWidth = 1;
    const step = 20.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RoomBox extends StatelessWidget {
  const _RoomBox({
    required this.room,
    required this.selected,
    required this.showTopWindow,
    required this.showBottomDoor,
    required this.onTap,
    required this.onSensorTap,
  });

  final _BlueprintRoom room;
  final bool selected;
  final bool showTopWindow;
  final bool showBottomDoor;
  final VoidCallback onTap;
  final VoidCallback onSensorTap;

  @override
  Widget build(BuildContext context) {
    final warning = room.status == 'Warning';
    final offline = room.status == 'Unmonitored' || room.status == 'Offline';
    final sensorColor = warning
        ? const Color(0xFFEF4444)
        : offline
            ? const Color(0xFF94A3B8)
            : const Color(0xFF22C55E);
    final wallColor = warning
        ? const Color(0xFFF87171)
        : selected
            ? const Color(0xFF93C5FD)
            : const Color(0xFFBFDBFE);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: double.infinity,
            height: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: selected
                  ? const Color(0xFF1E40AF).withValues(alpha: 0.65)
                  : const Color(0xFF173A6E).withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: wallColor,
                width: selected ? 2.4 : 1.6,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        room.name.toUpperCase(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          letterSpacing: 0.5,
                          color: warning ? const Color(0xFFFCA5A5) : Colors.white,
                        ),
                      ),
                    ),
                    // Clickable animated 2D sensor icon (green=safe, red=leak, grey=offline)
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: onSensorTap,
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PulseIndicator(
                              color: sensorColor,
                              size: 6,
                              active: !offline,
                            ),
                            const SizedBox(width: 2),
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: sensorColor.withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                                border: Border.all(color: sensorColor, width: 1),
                              ),
                              child: Icon(
                                Icons.sensors,
                                size: 12,
                                color: sensorColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  room.sensor,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFBFDBFE),
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
          // Exterior Window Symbol (top wall)
          if (showTopWindow)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: const Color(0xFF38BDF8),
                    border: Border.all(color: Colors.white, width: 0.8),
                  ),
                ),
              ),
            ),
          // Door Opening Symbol (bottom wall)
          if (showBottomDoor)
            Positioned(
              bottom: 0,
              left: 16,
              child: Container(
                width: 24,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFF0F2D59),
                  border: Border.all(color: const Color(0xFF93C5FD), width: 1),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
