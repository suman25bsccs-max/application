import 'package:material_ui/material_ui.dart';

import '../../core/app_constants.dart';
import '../../models/leak_report.dart';
import '../../providers/leak_controller.dart';
import '../../widgets/animated_tap.dart';
import '../../widgets/pulse_indicator.dart';

class LeakDashboardScreen extends StatefulWidget {
  const LeakDashboardScreen({
    super.key,
    required this.controller,
    required this.onReportLeak,
    required this.onViewReports,
  });

  final LeakController controller;
  final VoidCallback onReportLeak;
  final VoidCallback onViewReports;

  @override
  State<LeakDashboardScreen> createState() => _LeakDashboardScreenState();
}

class _LeakDashboardScreenState extends State<LeakDashboardScreen> {
  void _showNotificationCenter(BuildContext context) {
    final controller = widget.controller;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final reports = controller.reports;
            final unread = controller.unreadCount;
            final textTheme = Theme.of(context).textTheme;
            final colors = Theme.of(context).colorScheme;

            return ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 520),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Notifications ($unread unread)',
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        if (unread > 0)
                          TextButton(
                            onPressed: controller.markAllAsRead,
                            child: const Text('Mark all read'),
                          ),
                      ],
                    ),
                    const Divider(height: 16),
                    if (reports.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(child: Text('No notifications yet.')),
                      )
                    else
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: reports.length,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final report = reports[index];
                            final read = controller.isReportRead(report.id);
                            final isOpen = report.status == LeakStatus.open;
                            final accent = isOpen
                                ? const Color(0xFFDC2626)
                                : colors.primary;

                            return ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: accent.withValues(alpha: 0.12),
                                child: Icon(
                                  isOpen
                                      ? Icons.warning_amber_rounded
                                      : Icons.notifications_outlined,
                                  color: accent,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                report.title,
                                style: TextStyle(
                                  fontWeight:
                                      read ? FontWeight.w500 : FontWeight.w800,
                                ),
                              ),
                              subtitle: Text(report.location),
                              trailing: read
                                  ? Text(
                                      'Read',
                                      style: textTheme.labelSmall?.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    )
                                  : TextButton(
                                      onPressed: () =>
                                          controller.markAsRead(report.id),
                                      child: const Text('Mark read'),
                                    ),
                              onTap: () => controller.markAsRead(report.id),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final controller = widget.controller;
    final onReportLeak = widget.onReportLeak;
    final onViewReports = widget.onViewReports;

    return SafeArea(
      child: Column(
        children: [
          // Top Header Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border(
                bottom: BorderSide(color: Theme.of(context).dividerColor),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isCompact = constraints.maxWidth < 500;
                return Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppConstants.appName,
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.primary,
                            ),
                          ),
                          if (!isCompact)
                            Text(
                              AppConstants.appTagline,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                    ListenableBuilder(
                      listenable: controller,
                      builder: (context, _) {
                        final unread = controller.unreadCount;
                        return IconButton(
                          tooltip: 'Notifications',
                          onPressed: () => _showNotificationCenter(context),
                          icon: Badge(
                            isLabelVisible: unread > 0,
                            label: Text(unread > 99 ? '99+' : '$unread'),
                            child: const Icon(Icons.notifications_outlined),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    AnimatedTap(
                      child: FilledButton.icon(
                        onPressed: onReportLeak,
                        icon: const Icon(Icons.add_alert_outlined, size: 18),
                        label: Text(isCompact ? 'Report' : 'Report leak'),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Scrollable Dashboard Body
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: ListenableBuilder(
                  listenable: controller,
                  builder: (context, _) {
                    final recent = controller.reports.take(4).toList();
                    return ListView(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                      children: [
                        // Blue Hero Banner
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                colors.primary,
                                const Color(0xFF2563EB),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'WATER MONITORING OVERVIEW',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Stay ahead of water leaks',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Monitor open incidents, track repairs, and keep every facility protected.',
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 12,
                                runSpacing: 8,
                                children: [
                                  FilledButton.icon(
                                    onPressed: onReportLeak,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: colors.primary,
                                    ),
                                    icon: const Icon(Icons.add_circle_outline),
                                    label: const Text('New Alert'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: onViewReports,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      side: const BorderSide(color: Colors.white70),
                                    ),
                                    icon: const Icon(Icons.list_alt_outlined),
                                    label: const Text('View all alerts'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Responsive Summary Cards Grid
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final width = constraints.maxWidth;
                            final columns = width >= 900
                                ? 4
                                : width >= 540
                                    ? 2
                                    : 1;
                            final cardWidth = columns == 1
                                ? width
                                : (width - (columns - 1) * 12) / columns;

                            return Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                _SummaryCard(
                                  width: cardWidth,
                                  label: 'Total Sensors',
                                  value: '12',
                                  subtitle: '4 zones covered',
                                  icon: Icons.sensors_outlined,
                                  accent: colors.primary,
                                ),
                                _SummaryCard(
                                  width: cardWidth,
                                  label: 'Active Sensors',
                                  value: '11',
                                  subtitle: '92% online',
                                  icon: Icons.wifi_tethering_outlined,
                                  accent: const Color(0xFF059669),
                                ),
                                _SummaryCard(
                                  width: cardWidth,
                                  label: 'Leak Detected',
                                  value: controller.openCount.toString(),
                                  subtitle: controller.openCount == 0
                                      ? 'All clear'
                                      : 'Needs attention',
                                  icon: Icons.warning_amber_rounded,
                                  accent: const Color(0xFFDC2626),
                                  pulse: controller.openCount > 0,
                                ),
                                _SummaryCard(
                                  width: cardWidth,
                                  label: 'Water Valve',
                                  value: controller.valveOpen ? 'ON' : 'OFF',
                                  subtitle: controller.valveOpen
                                      ? 'Flow active'
                                      : 'Auto shut-off / Closed',
                                  icon: controller.valveOpen
                                      ? Icons.water_drop_outlined
                                      : Icons.block_outlined,
                                  accent: controller.valveOpen
                                      ? const Color(0xFF2563EB)
                                      : const Color(0xFFD97706),
                                  onTap: () => controller
                                      .setValveOpen(!controller.valveOpen),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        // Smart Water Valve Control Card
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final stack = constraints.maxWidth < 520;
                                final info = Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: (controller.valveOpen
                                                ? const Color(0xFF2563EB)
                                                : const Color(0xFFD97706))
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Icon(
                                        controller.valveOpen
                                            ? Icons.water_drop_rounded
                                            : Icons.block_rounded,
                                        color: controller.valveOpen
                                            ? const Color(0xFF2563EB)
                                            : const Color(0xFFD97706),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Smart Water Valve',
                                            style: textTheme.titleMedium
                                                ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          Text(
                                            controller.valveOpen
                                                ? 'Status: ON • Auto-closes on leak detection'
                                                : 'Status: OFF • Main water supply shut off',
                                            style:
                                                textTheme.bodySmall?.copyWith(
                                              color: colors.onSurfaceVariant,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );

                                final controls = Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    FilledButton(
                                      onPressed: controller.valveOpen
                                          ? null
                                          : () => controller.setValveOpen(true),
                                      child: const Text('ON'),
                                    ),
                                    OutlinedButton(
                                      onPressed: controller.valveOpen
                                          ? () =>
                                              controller.setValveOpen(false)
                                          : null,
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor:
                                            const Color(0xFFDC2626),
                                        side: const BorderSide(
                                          color: Color(0xFFDC2626),
                                        ),
                                      ),
                                      child: const Text('OFF'),
                                    ),
                                  ],
                                );

                                if (stack) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      info,
                                      const SizedBox(height: 14),
                                      controls,
                                    ],
                                  );
                                }
                                return Row(
                                  children: [
                                    Expanded(child: info),
                                    const SizedBox(width: 16),
                                    controls,
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Recent Alerts Card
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
                                        'Recent Alerts',
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: onViewReports,
                                      child: const Text('See all'),
                                    ),
                                  ],
                                ),
                                const Divider(height: 20),
                                if (recent.isEmpty)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 16),
                                    child: Center(
                                      child: Text('No leak alerts recorded yet.'),
                                    ),
                                  )
                                else
                                  for (var i = 0; i < recent.length; i++) ...[
                                    _RecentAlertTile(report: recent[i]),
                                    if (i != recent.length - 1) const Divider(height: 16),
                                  ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.width,
    required this.label,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.accent,
    this.pulse = false,
    this.onTap,
  });

  final double width;
  final String label;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final bool pulse;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        value,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      if (pulse) ...[
                        const SizedBox(width: 6),
                        PulseIndicator(color: accent, size: 7),
                      ],
                    ],
                  ),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: accent,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    return SizedBox(
      width: width,
      child: onTap == null ? card : AnimatedTap(onTap: onTap, child: card),
    );
  }
}

class _RecentAlertTile extends StatelessWidget {
  const _RecentAlertTile({required this.report});

  final LeakReport report;

  Color _statusColor(LeakStatus status) {
    return switch (status) {
      LeakStatus.open => const Color(0xFFDC2626),
      LeakStatus.inProgress => const Color(0xFF2563EB),
      LeakStatus.resolved => const Color(0xFF059669),
    };
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(report.status);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                report.title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              Text(
                report.location,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PulseIndicator(
                color: color,
                size: 7,
                active: report.status == LeakStatus.open,
              ),
              const SizedBox(width: 4),
              Text(
                report.status.label,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
