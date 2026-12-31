import 'package:material_ui/material_ui.dart';

import '../../models/leak_report.dart';
import '../../providers/leak_controller.dart';
import '../../widgets/pulse_indicator.dart';

class LeakReportsScreen extends StatelessWidget {
  const LeakReportsScreen({
    super.key,
    required this.controller,
  });

  final LeakController controller;

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    final hh = date.hour.toString().padLeft(2, '0');
    final mm = date.minute.toString().padLeft(2, '0');
    return '$y-$m-$d  $hh:$mm';
  }

  Color _statusColor(LeakStatus status) {
    return switch (status) {
      LeakStatus.open => const Color(0xFFDC2626),
      LeakStatus.inProgress => const Color(0xFF2563EB),
      LeakStatus.resolved => const Color(0xFF059669),
    };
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
            listenable: controller,
            builder: (context, _) {
              final reports = controller.filteredReports;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                    child: Text(
                      'Alert History',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                    child: Text(
                      'Stored leak events (${controller.reports.length} total) with dates, locations, and statuses.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                    child: Row(
                      children: [
                        FilterChip(
                          label: const Text('All'),
                          selected: controller.statusFilter == null,
                          onSelected: (_) => controller.setFilter(null),
                        ),
                        const SizedBox(width: 8),
                        for (final status in LeakStatus.values) ...[
                          FilterChip(
                            label: Text(status.label),
                            selected: controller.statusFilter == status,
                            onSelected: (_) => controller.setFilter(status),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: reports.isEmpty
                        ? const Center(
                            child: Text('No leak events match this filter.'),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                            itemCount: reports.length,
                            separatorBuilder: (_, _) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final report = reports[index];
                              final statusColor = _statusColor(report.status);
                              final isOpen = report.status == LeakStatus.open;

                              return Card(
                                child: ListTile(
                                  contentPadding: const EdgeInsets.all(16),
                                  leading: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: statusColor.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      isOpen
                                          ? Icons.warning_amber_rounded
                                          : Icons.history_rounded,
                                      color: statusColor,
                                    ),
                                  ),
                                  title: Text(
                                    report.title,
                                    style: const TextStyle(fontWeight: FontWeight.w700),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Location: ${report.location}'),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Date: ${_formatDate(report.createdAt)}',
                                          style: textTheme.bodySmall?.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                        ),
                                        if (report.description.isNotEmpty) ...[
                                          const SizedBox(height: 4),
                                          Text(report.description),
                                        ],
                                      ],
                                    ),
                                  ),
                                  trailing: PopupMenuButton<LeakStatus>(
                                    initialValue: report.status,
                                    onSelected: (status) =>
                                        controller.updateStatus(report.id, status),
                                    itemBuilder: (context) => LeakStatus.values
                                        .map(
                                          (status) => PopupMenuItem(
                                            value: status,
                                            child: Text(status.label),
                                          ),
                                        )
                                        .toList(),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: statusColor.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          PulseIndicator(
                                            color: statusColor,
                                            size: 6,
                                            active: isOpen,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            report.status.label,
                                            style: TextStyle(
                                              color: statusColor,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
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
