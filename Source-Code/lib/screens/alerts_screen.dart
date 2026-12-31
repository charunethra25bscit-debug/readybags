import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  static const List<String> _filters = ['All', 'Warnings', 'Advisories', 'Announcements'];
  String _selectedFilter = 'All';

  bool _bagReminderEnabled = true;
  bool _safetyUpdatesEnabled = true;
  bool _drillReminderEnabled = false;

  final List<_AlertNotification> _notifications = [
    _AlertNotification(
      title: 'Heavy Rainfall Advisory',
      message: 'Moderate to heavy rain expected over the next 6 hours. Avoid low-lying underpasses and clear rooftop drains.',
      category: 'Advisories',
      distance: '3.2 km away',
      timeAgo: '15 min ago',
      icon: Icons.water_drop_outlined,
      accent: Color(0xFF0277BD),
      read: false,
    ),
    _AlertNotification(
      title: 'High-Wind Watch',
      message: 'Gusty winds up to 65 km/h possible near coastal and open areas. Secure loose outdoor items and stay alert.',
      category: 'Warnings',
      distance: '12 km away',
      timeAgo: '2 hrs ago',
      icon: Icons.warning_amber_rounded,
      accent: AppTheme.alertRed,
      read: false,
    ),
    _AlertNotification(
      title: 'Community Cyclone Drill',
      message: 'Mock evacuation drill scheduled this Saturday at 10:00 AM at the Community Relief Center.',
      category: 'Announcements',
      distance: 'City-wide',
      timeAgo: '1 hr ago',
      icon: Icons.campaign_outlined,
      accent: AppTheme.seed,
      read: true,
    ),
    _AlertNotification(
      title: 'Safe Drinking Water Notice',
      message: 'Boil tap water for at least 1 minute after heavy flooding as a precautionary health measure.',
      category: 'Announcements',
      distance: 'Local Zone',
      timeAgo: 'Today',
      icon: Icons.health_and_safety_outlined,
      accent: AppTheme.safeGreen,
      read: true,
    ),
  ];

  List<_AlertNotification> get _filteredNotifications {
    if (_selectedFilter == 'All') return _notifications;
    return _notifications.where((n) => n.category == _selectedFilter).toList();
  }

  void _markAllRead() {
    setState(() {
      for (var i = 0; i < _notifications.length; i++) {
        _notifications[i] = _notifications[i].copyWith(read: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final unreadCount = _notifications.where((n) => !n.read).length;
    final visibleItems = _filteredNotifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Emergency Alerts'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: unreadCount > 0
                    ? AppTheme.warningAmber.withValues(alpha: 0.14)
                    : colors.primaryContainer.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    unreadCount > 0 ? Icons.notifications_active : Icons.check_circle_outline,
                    color: unreadCount > 0 ? AppTheme.warningAmber : colors.onPrimaryContainer,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          unreadCount > 0
                              ? '$unreadCount unread nearby notification(s)'
                              : 'You are all caught up',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Important disaster warnings and safety announcements for your area.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  return FilterChip(
                    label: Text(filter),
                    selected: filter == _selectedFilter,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            ...visibleItems.map((item) {
              final originalIndex = _notifications.indexOf(item);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  color: colors.surface,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _notifications[originalIndex] = item.copyWith(read: true);
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: item.accent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(item.icon, color: item.accent, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        style: theme.textTheme.titleSmall?.copyWith(
                                          fontWeight: item.read ? FontWeight.w600 : FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    if (!item.read)
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: item.accent,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.message,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                    height: 1.35,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${item.category} • ${item.distance} • ${item.timeAgo}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: item.accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
            Text(
              'Notification Reminders',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Schedule alerts for kit checks, safety updates, and drills',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 10),
            Card(
              color: colors.surface,
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: const Icon(Icons.backpack_outlined),
                    title: const Text(
                      'Emergency Bag Preparation',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text('Monthly reminder to check food, water & medicines'),
                    value: _bagReminderEnabled,
                    onChanged: (value) => setState(() => _bagReminderEnabled = value),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.security_outlined),
                    title: const Text(
                      'Safety Updates',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text('Alerts for new warnings and official advisories'),
                    value: _safetyUpdatesEnabled,
                    onChanged: (value) => setState(() => _safetyUpdatesEnabled = value),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.event_repeat_outlined),
                    title: const Text(
                      'Preparedness Activities',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text('Reminders for family drills & evacuation plan reviews'),
                    value: _drillReminderEnabled,
                    onChanged: (value) => setState(() => _drillReminderEnabled = value),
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

class _AlertNotification {
  const _AlertNotification({
    required this.title,
    required this.message,
    required this.category,
    required this.distance,
    required this.timeAgo,
    required this.icon,
    required this.accent,
    required this.read,
  });

  final String title;
  final String message;
  final String category;
  final String distance;
  final String timeAgo;
  final IconData icon;
  final Color accent;
  final bool read;

  _AlertNotification copyWith({bool? read}) {
    return _AlertNotification(
      title: title,
      message: message,
      category: category,
      distance: distance,
      timeAgo: timeAgo,
      icon: icon,
      accent: accent,
      read: read ?? this.read,
    );
  }
}
