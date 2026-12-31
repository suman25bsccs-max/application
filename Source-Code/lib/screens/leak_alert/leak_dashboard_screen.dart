import 'package:material_ui/material_ui.dart';

import '../../core/app_constants.dart';
import '../../models/leak_report.dart';
import '../../providers/leak_controller.dart';
import '../../widgets/animated_tap.dart';
import '../../widgets/pulse_indicator.dart';

class LeakDashboardScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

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
                                  label: 'Total Alerts',
                                  count: controller.reports.length,
                                  icon: Icons.water_drop_outlined,
                                  accent: colors.primary,
                                ),
                                _SummaryCard(
                                  width: cardWidth,
                                  label: 'Open',
                                  count: controller.openCount,
                                  icon: Icons.warning_amber_rounded,
                                  accent: const Color(0xFFDC2626),
                                ),
                                _SummaryCard(
                                  width: cardWidth,
                                  label: 'In Progress',
                                  count: controller.inProgressCount,
                                  icon: Icons.build_circle_outlined,
                                  accent: const Color(0xFF2563EB),
                                ),
                                _SummaryCard(
                                  width: cardWidth,
                                  label: 'Resolved',
                                  count: controller.resolvedCount,
                                  icon: Icons.check_circle_outline,
                                  accent: const Color(0xFF059669),
                                ),
                              ],
                            );
                          },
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
    required this.count,
    required this.icon,
    required this.accent,
  });

  final double width;
  final String label;
  final int count;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Card(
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    count.toString(),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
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
