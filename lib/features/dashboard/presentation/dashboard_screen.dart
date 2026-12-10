import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Consumer(
                                builder: (context, ref, child) {
                                  final profile = ref.watch(profileProvider);
                                  return profile.when(
                                    loading: () => Text(
                                      'Good evening',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    error: (_, _) => Text(
                                      'Good evening',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    data: (value) => Text(
                                      'Good evening, ${value?.displayName ?? 'Alex'}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  );
                                },
                              ),
                            ),
                            IconButton(
                              tooltip: 'Local profile',
                              onPressed: () => context.push('/profile'),
                              icon: const Icon(Icons.person_outline),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Sunday, December 6',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList.list(
                    children: [
                      _SleepCard(),
                      const SizedBox(height: 16),
                      _MonitoringCard(onTap: () => context.push('/monitoring')),
                      const SizedBox(height: 24),
                      Text(
                        'Today’s habits',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      const _TodayHabits(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const _SleepPage(),
          const _RoutinesPage(),
          const _InsightsPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.nightlight_outlined),
            label: 'Sleep',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            label: 'Routines',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            label: 'Insights',
          ),
        ],
      ),
    );
  }
}

class _SleepCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF292D62), Color(0xFF191E42)],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LAST ESTIMATED SLEEP',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '7h 42m',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  '11:18 PM – 7:00 AM',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          Container(
            width: 82,
            height: 82,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceHigh,
            ),
            alignment: Alignment.center,
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '86',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
                Text(
                  'estimate',
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonitoringCard extends ConsumerWidget {
  const _MonitoringCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setting = ref.watch(settingsProvider);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.nightlight_round,
                color: AppColors.primaryBright,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: setting.when(
                loading: () => const Text('Checking monitoring'),
                error: (_, _) => const Text('Monitoring status unavailable'),
                data: (value) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value?.monitoringEnabled == true
                          ? 'Monitoring preference enabled'
                          : 'Monitoring not enabled',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      value?.monitoringEnabled == true
                          ? 'Native monitoring is not implemented yet.'
                          : 'Choose how monitoring should be configured.',
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            TextButton(onPressed: onTap, child: const Text('Set up')),
          ],
        ),
      ),
    );
  }
}

class _FeaturePage extends StatelessWidget {
  const _FeaturePage({
    required this.title,
    required this.icon,
    required this.message,
  });

  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 24),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary.withValues(alpha: 0.14),
                      ),
                      child: Icon(
                        icon,
                        size: 44,
                        color: AppColors.primaryBright,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SleepPage extends StatelessWidget {
  const _SleepPage();

  @override
  Widget build(BuildContext context) {
    return const _FeaturePage(
      title: 'Sleep',
      icon: Icons.nightlight_round,
      message: 'Sleep tracking is not enabled yet. Add sleep sessions manually or enable monitoring in a future setup step.',
    );
  }
}

String _dateKey(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

class _TodayHabits extends ConsumerStatefulWidget {
  const _TodayHabits();

  @override
  ConsumerState<_TodayHabits> createState() => _TodayHabitsState();
}

class _TodayHabitsState extends ConsumerState<_TodayHabits> {
  final Map<int, bool> _completed = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = ref.read(appDatabaseProvider);
    final logs = await db.logsForDate(_dateKey(DateTime.now()));
    if (!mounted) return;
    setState(() {
      _completed
        ..clear()
        ..addEntries(logs.map((log) => MapEntry(log.habitId, log.completed)));
    });
  }

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(habitsProvider);
    return habits.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => const Text('Could not load habits'),
      data: (items) {
        if (items.isEmpty) {
          return const Text('No active habits. Open Routines to add one.');
        }
        return Column(
          children: [
            for (var index = 0; index < items.length; index++) ...[
              if (index > 0) const SizedBox(height: 10),
              Card(
                margin: EdgeInsets.zero,
                child: CheckboxListTile(
                  value: _completed[items[index].id] ?? false,
                  onChanged: (value) async {
                    final completed = value ?? false;
                    await ref
                        .read(appDatabaseProvider)
                        .setHabitCompleted(
                          items[index].id,
                          _dateKey(DateTime.now()),
                          completed,
                        );
                    if (!mounted) return;
                    setState(() => _completed[items[index].id] = completed);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(items[index].title),
                  secondary: Icon(
                    Icons.check_circle_outline,
                    color: AppColors.cyan,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _RoutinesPage extends ConsumerStatefulWidget {
  const _RoutinesPage();

  @override
  ConsumerState<_RoutinesPage> createState() => _RoutinesPageState();
}

class _RoutinesPageState extends ConsumerState<_RoutinesPage> {
  Future<void> _addHabit() async {
    final controller = TextEditingController();
    final title = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add habit'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Habit name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (title == null || title.isEmpty) return;
    await ref.read(appDatabaseProvider).addHabit(title, 0xe838);
    ref.invalidate(habitsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(habitsProvider);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Routines',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                IconButton(
                  onPressed: _addHabit,
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: 'Add habit',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: habits.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) =>
                    const Center(child: Text('Could not load routines')),
                data: (items) => items.isEmpty
                    ? const Center(
                        child: Text('No habits yet. Add your first habit.'),
                      )
                    : ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final habit = items[index];
                          return Card(
                            margin: EdgeInsets.zero,
                            child: ListTile(
                              leading: Icon(
                                Icons.check_circle_outline,
                                color: AppColors.cyan,
                              ),
                              title: Text(habit.title),
                              subtitle: TextButton(
                                onPressed: () async {
                                  final db = ref.read(appDatabaseProvider);
                                  final history = await db.historyForHabit(
                                    habit.id,
                                  );
                                  if (!context.mounted) return;
                                  showModalBottomSheet<void>(
                                    context: context,
                                    builder: (_) => Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${habit.title} history',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge,
                                          ),
                                          const SizedBox(height: 12),
                                          if (history.isEmpty)
                                            const Text(
                                              'No completed dates recorded yet.',
                                            ),
                                          for (final log in history)
                                            if (log.completed)
                                              ListTile(
                                                dense: true,
                                                leading: const Icon(
                                                  Icons.check_circle_outline,
                                                ),
                                                title: Text(log.dateKey),
                                              ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                child: const Text('View history'),
                              ),
                              trailing: IconButton(
                                tooltip: 'Archive habit',
                                onPressed: () async {
                                  await ref
                                      .read(appDatabaseProvider)
                                      .deleteHabit(habit.id);
                                  ref.invalidate(habitsProvider);
                                },
                                icon: const Icon(Icons.archive_outlined),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InsightsPage extends StatelessWidget {
  const _InsightsPage();

  @override
  Widget build(BuildContext context) {
    return const _FeaturePage(
      title: 'Insights',
      icon: Icons.insights_outlined,
      message: 'Weekly and monthly insights will appear after local sleep and routine data are available.',
    );
  }
}
