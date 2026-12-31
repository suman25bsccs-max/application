import 'package:material_ui/material_ui.dart';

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
  const LeakBlueprintScreen({super.key});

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
    final rows = _floors[_selectedFloor]!;
    final active = _selectedRoom;
    final isWarning = active.status == 'Warning';
    final statusColor = isWarning ? const Color(0xFFDC2626) : const Color(0xFF059669);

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
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: colors.primary.withValues(alpha: 0.45),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              for (var r = 0; r < rows.length; r++) ...[
                                if (r > 0) const SizedBox(height: 8),
                                SizedBox(
                                  height: 120,
                                  child: Row(
                                    children: [
                                      for (var c = 0; c < rows[r].length; c++) ...[
                                        if (c > 0) const SizedBox(width: 8),
                                        Expanded(
                                          flex: rows[r][c].flex,
                                          child: _RoomBox(
                                            room: rows[r][c],
                                            selected: rows[r][c].name == active.name,
                                            onTap: () => setState(
                                              () => _selectedRoomName = rows[r][c].name,
                                            ),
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
  }
}

class _RoomBox extends StatelessWidget {
  const _RoomBox({
    required this.room,
    required this.selected,
    required this.onTap,
  });

  final _BlueprintRoom room;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final warning = room.status == 'Warning';
    final accent = warning ? const Color(0xFFDC2626) : colors.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected ? accent.withValues(alpha: 0.12) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? accent : colors.primary.withValues(alpha: 0.35),
            width: selected ? 2 : 1.2,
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
                    room.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: warning ? const Color(0xFFDC2626) : const Color(0xFF0F172A),
                    ),
                  ),
                ),
                PulseIndicator(
                  color: warning ? const Color(0xFFDC2626) : const Color(0xFF059669),
                  size: 6,
                  active: warning,
                ),
              ],
            ),
            Text(
              room.sensor,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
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
