import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';

class MonitoringScreen extends ConsumerStatefulWidget {
  const MonitoringScreen({super.key});

  @override
  ConsumerState<MonitoringScreen> createState() => _MonitoringScreenState();
}

class _MonitoringScreenState extends ConsumerState<MonitoringScreen> {
  bool _loading = true;
  bool _enabled = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final setting = await ref.read(appDatabaseProvider).settings();
    if (!mounted) return;
    setState(() {
      _enabled = setting?.monitoringEnabled ?? false;
      _loading = false;
    });
  }

  Future<void> _setEnabled(bool value) async {
    setState(() {
      _enabled = value;
    });
    await ref.read(appDatabaseProvider).setMonitoringEnabled(value);
    ref.invalidate(settingsProvider);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sleep monitoring')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Card(
                  child: SwitchListTile(
                    value: _enabled,
                    onChanged: _setEnabled,
                    title: const Text('Enable monitoring preference'),
                    subtitle: const Text(
                      'Saves your choice locally. Native monitoring has not been implemented yet.',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Available now',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 8),
                        Text('• Local preference storage'),
                        Text('• Manual sleep entry UI is planned'),
                        SizedBox(height: 12),
                        Text(
                          'Not available yet',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 8),
                        Text('• Screen-state monitoring'),
                        Text('• Motion sensing'),
                        Text('• Android UsageStatsManager'),
                        Text('• iOS HealthKit sleep data'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Phone inactivity cannot prove sleep. Any estimates in this app must be confirmed by the user.',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ],
            ),
    );
  }
}
