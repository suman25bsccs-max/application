import 'package:material_ui/material_ui.dart';

import '../../models/leak_report.dart';
import '../../providers/leak_controller.dart';

class LeakReportsScreen extends StatelessWidget {
  const LeakReportsScreen({
    super.key,
    required this.controller,
  });

  final LeakController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListenableBuilder(
            listenable: controller,
            builder: (context, _) {
              final reports = controller.filteredReports;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                    child: Text(
                      'Leak Alerts',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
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
                        ? const Center(child: Text('No leak alerts match this filter.'))
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                            itemCount: reports.length,
                            separatorBuilder: (_, _) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final report = reports[index];
                              return Card(
                                child: ListTile(
                                  contentPadding: const EdgeInsets.all(16),
                                  title: Text(
                                    report.title,
                                    style: const TextStyle(fontWeight: FontWeight.w700),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text(
                                      '${report.location}\n${report.description}',
                                    ),
                                  ),
                                  isThreeLine: true,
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
                                    child: Chip(label: Text(report.status.label)),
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
