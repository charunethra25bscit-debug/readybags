import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'admin_dashboard_screen.dart';
import 'emergency_bag_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.onNavigate});

  /// Tab indices in the main app shell:
  /// 0 = Home, 1 = Dashboard, 2 = Alerts, 3 = Shelters, 4 = Guide.
  final ValueChanged<int> onNavigate;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<_ChecklistItem> _items = [
    _ChecklistItem(
      category: '72-Hour Go-Bag',
      title: 'Water & non-perishable food (3-day supply)',
      completed: true,
    ),
    _ChecklistItem(
      category: '72-Hour Go-Bag',
      title: 'First aid kit, bandages & prescriptions',
      completed: true,
    ),
    _ChecklistItem(
      category: '72-Hour Go-Bag',
      title: 'Flashlight, whistle & spare batteries',
      completed: false,
    ),
    _ChecklistItem(
      category: 'Documents',
      title: 'Waterproof pouch with IDs & insurance copies',
      completed: true,
    ),
    _ChecklistItem(
      category: 'Family Plan',
      title: 'Save emergency contacts & meeting point',
      completed: false,
    ),
    _ChecklistItem(
      category: 'Home Safety',
      title: 'Locate main water, gas & power shut-off valves',
      completed: false,
    ),
  ];

  void _showEmergencyContacts(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.emergency, color: AppTheme.alertRed),
                    const SizedBox(width: 10),
                    Text(
                      'Emergency Helplines',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Quick dial numbers available 24/7 during emergencies.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 14),
                const _HelplineRow(label: 'National Emergency', number: '112', color: AppTheme.alertRed),
                const _HelplineRow(label: 'Disaster Helpline', number: '1078', color: AppTheme.seed),
                const _HelplineRow(label: 'Ambulance & Medical', number: '108', color: AppTheme.safeGreen),
                const _HelplineRow(label: 'Fire & Rescue', number: '101', color: AppTheme.warningAmber),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completedCount = _items.where((item) => item.completed).length;
    final totalCount = _items.length;
    final progress = totalCount == 0 ? 0.0 : completedCount / totalCount;
    final percent = (progress * 100).round();

    final statusLabel = percent >= 80
        ? 'Well Prepared'
        : percent >= 50
            ? 'In Progress'
            : 'Action Needed';
    final statusColor = percent >= 80
        ? AppTheme.safeGreen
        : percent >= 50
            ? AppTheme.warningAmber
            : AppTheme.alertRed;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preparedness Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Emergency Helplines',
            onPressed: () => _showEmergencyContacts(context),
            icon: const Icon(Icons.sos, color: AppTheme.alertRed),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            _buildReadinessHero(theme, colors, progress, percent, completedCount, totalCount, statusLabel, statusColor),
            const SizedBox(height: 16),
            _buildSummaryRow(theme, colors, completedCount, totalCount),
            const SizedBox(height: 24),
            Text(
              'Quick Access',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            _buildQuickAccessGrid(context, colors),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Checklist Progress',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const EmergencyBagScreen()),
                    );
                  },
                  icon: const Icon(Icons.backpack_outlined, size: 18),
                  label: Text('Emergency Bag ($completedCount/$totalCount)'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _buildChecklistCard(theme, colors, progress, statusColor),
            const SizedBox(height: 24),
            Text(
              'Emergency Preparedness Info',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            const _PreparednessTipCard(
              icon: Icons.water_drop_outlined,
              accent: Color(0xFF0277BD),
              title: 'Flood & Heavy Rain Advisory',
              description: 'Keep drains clear, store electronics on higher shelves, and never drive through flooded roads.',
            ),
            const SizedBox(height: 10),
            const _PreparednessTipCard(
              icon: Icons.local_fire_department_outlined,
              accent: AppTheme.alertRed,
              title: 'Monthly Fire Safety Check',
              description: 'Test smoke alarms, inspect fire extinguishers, and confirm two unobstructed exit routes.',
            ),
            const SizedBox(height: 10),
            const _PreparednessTipCard(
              icon: Icons.family_restroom_outlined,
              accent: AppTheme.safeGreen,
              title: 'Household Communication Plan',
              description: 'Write down key contacts on paper in case mobile networks or batteries fail during an outage.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReadinessHero(
    ThemeData theme,
    ColorScheme colors,
    double progress,
    int percent,
    int completedCount,
    int totalCount,
    String statusLabel,
    Color statusColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, const Color(0xFF16697A)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 78,
            height: 78,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.22),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
                Center(
                  child: Text(
                    '$percent%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    statusLabel,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Emergency Readiness',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'You have completed $completedCount of $totalCount preparedness tasks.',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(ThemeData theme, ColorScheme colors, int completedCount, int totalCount) {
    return Row(
      children: [
        Expanded(
          child: _MetricTile(
            label: 'Kit Tasks',
            value: '$completedCount/$totalCount',
            icon: Icons.checklist,
            accent: AppTheme.safeGreen,
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: _MetricTile(
            label: 'Active Alerts',
            value: '0 Severe',
            icon: Icons.warning_amber_rounded,
            accent: AppTheme.warningAmber,
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: _MetricTile(
            label: 'Helpline',
            value: '112',
            icon: Icons.phone_in_talk,
            accent: AppTheme.alertRed,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAccessGrid(BuildContext context, ColorScheme colors) {
    final actions = [
      _QuickAction(
        title: 'Active Alerts',
        subtitle: 'Check warnings',
        icon: Icons.notifications_active_outlined,
        accent: AppTheme.warningAmber,
        onTap: () => widget.onNavigate(2),
      ),
      _QuickAction(
        title: 'Safe Shelters',
        subtitle: 'Find relief hubs',
        icon: Icons.location_on_outlined,
        accent: AppTheme.safeGreen,
        onTap: () => widget.onNavigate(3),
      ),
      _QuickAction(
        title: 'Safety Guide',
        subtitle: 'Action steps',
        icon: Icons.menu_book_outlined,
        accent: colors.primary,
        onTap: () => widget.onNavigate(4),
      ),
      _QuickAction(
        title: 'Account',
        subtitle: 'Sign in / Register',
        icon: Icons.person_outline,
        accent: const Color(0xFF5E35B1),
        onTap: () => _showAccountOptions(context),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.75,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        return Card(
          color: colors.surface,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: action.onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: action.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(action.icon, color: action.accent, size: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          action.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        Text(
                          action.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                      ],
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

  void _showAccountOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.login),
                  title: const Text('Sign In'),
                  subtitle: const Text('Access your existing SafeGuard account'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person_add_outlined),
                  title: const Text('Create Account'),
                  subtitle: const Text('Register a new household profile'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const RegisterScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.admin_panel_settings_outlined),
                  title: const Text('Admin Dashboard'),
                  subtitle: const Text('Manage disasters, guidelines, alerts & users'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const AdminDashboardScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildChecklistCard(
    ThemeData theme,
    ColorScheme colors,
    double progress,
    Color statusColor,
  ) {
    return Card(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: colors.surfaceContainerHighest,
                color: statusColor,
              ),
            ),
            const SizedBox(height: 8),
            ...List.generate(_items.length, (index) {
              final item = _items[index];
              return CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: item.completed,
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    decoration: item.completed ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(
                  item.category,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _items[index] = item.copyWith(completed: value ?? false);
                  });
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: accent, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreparednessTipCard extends StatelessWidget {
  const _PreparednessTipCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.35,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HelplineRow extends StatelessWidget {
  const _HelplineRow({
    required this.label,
    required this.number,
    required this.color,
  });

  final String label;
  final String number;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          number,
          style: TextStyle(color: color, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _QuickAction {
  const _QuickAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final VoidCallback onTap;
}

class _ChecklistItem {
  const _ChecklistItem({
    required this.category,
    required this.title,
    required this.completed,
  });

  final String category;
  final String title;
  final bool completed;

  _ChecklistItem copyWith({bool? completed}) {
    return _ChecklistItem(
      category: category,
      title: title,
      completed: completed ?? this.completed,
    );
  }
}
