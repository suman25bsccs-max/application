import 'package:material_ui/material_ui.dart';

class LeakTipsScreen extends StatelessWidget {
  const LeakTipsScreen({super.key});

  static const _tips = <(String, String)>[
    (
      'Check the water meter',
      'Turn off all taps and check if the meter dial moves. Movement indicates a hidden leak.',
    ),
    (
      'Inspect under sinks',
      'Look for moisture, discoloration, or slow drips around traps and supply valves.',
    ),
    (
      'Shut off the main valve',
      'For high-severity pipe bursts, shut off the nearest isolation valve before reporting.',
    ),
    (
      'Document location clearly',
      'Include building, floor, and nearest fixture so maintenance teams can respond faster.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            children: [
              Text(
                'Prevention Tips',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 16),
              for (final tip in _tips) ...[
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: const Icon(Icons.water_drop_outlined),
                    title: Text(
                      tip.$1,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(tip.$2),
                    ),
                  ),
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
