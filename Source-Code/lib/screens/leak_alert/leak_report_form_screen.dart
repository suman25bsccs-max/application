import 'package:material_ui/material_ui.dart';

import '../../models/leak_report.dart';
import '../../providers/leak_controller.dart';

class LeakReportFormScreen extends StatefulWidget {
  const LeakReportFormScreen({
    super.key,
    required this.controller,
    required this.onSubmitted,
  });

  final LeakController controller;
  final VoidCallback onSubmitted;

  @override
  State<LeakReportFormScreen> createState() => _LeakReportFormScreenState();
}

class _LeakReportFormScreenState extends State<LeakReportFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  LeakSeverity _severity = LeakSeverity.medium;

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await widget.controller.addReport(
      title: _titleController.text,
      location: _locationController.text,
      description: _descriptionController.text,
      severity: _severity,
    );

    _titleController.clear();
    _locationController.clear();
    _descriptionController.clear();
    setState(() => _severity = LeakSeverity.medium);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Leak alert saved locally.')),
    );
    widget.onSubmitted();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            children: [
              Text(
                'Report a Leak',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 16),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        hintText: 'e.g., Restroom pipe drip',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty) ? 'Enter a title' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _locationController,
                      decoration: const InputDecoration(
                        labelText: 'Location',
                        hintText: 'e.g., Block B - 2nd floor',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => (value == null || value.trim().isEmpty)
                          ? 'Enter a location'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<LeakSeverity>(
                      initialValue: _severity,
                      decoration: const InputDecoration(
                        labelText: 'Severity',
                        border: OutlineInputBorder(),
                      ),
                      items: LeakSeverity.values
                          .map(
                            (severity) => DropdownMenuItem(
                              value: severity,
                              child: Text(severity.label),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _severity = value);
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Notes',
                        hintText: 'Describe the leak and any immediate risk',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Save Leak Alert'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
