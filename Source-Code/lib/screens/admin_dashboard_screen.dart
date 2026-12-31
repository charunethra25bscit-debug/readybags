import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  final List<_AdminItem> _disasters = [
    const _AdminItem(title: 'Floods', subtitle: 'Heavy rain, river overflow & coastal surge'),
    const _AdminItem(title: 'Earthquakes', subtitle: 'Tectonic plate shifts & aftershocks'),
    const _AdminItem(title: 'Cyclones', subtitle: 'High winds, storm surges & torrential rain'),
    const _AdminItem(title: 'Wildfires & Urban Fires', subtitle: 'Smoke hazards & rapid evacuation'),
  ];

  final List<_AdminItem> _guidelines = [
    const _AdminItem(title: 'Before, During & After Flood', subtitle: 'Published • Updated today'),
    const _AdminItem(title: 'Drop, Cover & Hold On', subtitle: 'Published • Earthquake safety'),
    const _AdminItem(title: 'Fire Evacuation (PASS & Stairs)', subtitle: 'Published • Fire safety'),
  ];

  final List<_AdminItem> _announcements = [
    const _AdminItem(title: 'Heavy Rainfall Advisory', subtitle: 'Active • 3.2 km zone'),
    const _AdminItem(title: 'Community Cyclone Drill', subtitle: 'Scheduled • Saturday 10:00 AM'),
  ];

  final List<_AdminUser> _users = [
    const _AdminUser(name: 'Asha Nair', email: 'asha@example.com', role: 'Citizen', active: true),
    const _AdminUser(name: 'Karthik Raj', email: 'karthik@example.com', role: 'Volunteer', active: true),
    const _AdminUser(name: 'Meera Menon', email: 'meera@example.com', role: 'Responder', active: true),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _showAddDialog() async {
    final tab = _tabController.index;
    final titleController = TextEditingController();
    final subtitleController = TextEditingController();

    final heading = switch (tab) {
      0 => 'Add Disaster Info',
      1 => 'Add Safety Guideline',
      2 => 'Post Announcement',
      _ => 'Add User',
    };

    final label1 = tab == 3 ? 'Full Name' : 'Title';
    final label2 = tab == 3 ? 'Email Address' : 'Description / Details';

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(heading),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: label1),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: subtitleController,
                decoration: InputDecoration(labelText: label2),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (titleController.text.trim().isEmpty) return;
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (saved == true && mounted) {
      final t = titleController.text.trim();
      final s = subtitleController.text.trim();
      setState(() {
        switch (tab) {
          case 0:
            _disasters.add(_AdminItem(title: t, subtitle: s.isEmpty ? 'Disaster profile' : s));
          case 1:
            _guidelines.add(_AdminItem(title: t, subtitle: s.isEmpty ? 'Published guideline' : s));
          case 2:
            _announcements.add(_AdminItem(title: t, subtitle: s.isEmpty ? 'Active announcement' : s));
          default:
            _users.add(_AdminUser(name: t, email: s.isEmpty ? 'user@example.com' : s, role: 'Citizen', active: true));
        }
      });
    }

    titleController.dispose();
    subtitleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(icon: Icon(Icons.public), text: 'Disasters'),
            Tab(icon: Icon(Icons.menu_book_outlined), text: 'Guidelines'),
            Tab(icon: Icon(Icons.campaign_outlined), text: 'Alerts'),
            Tab(icon: Icon(Icons.group_outlined), text: 'Users'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Entry'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, const Color(0xFF16697A)],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatChip(label: 'Disasters', value: '${_disasters.length}'),
                  _StatChip(label: 'Guidelines', value: '${_guidelines.length}'),
                  _StatChip(label: 'Alerts', value: '${_announcements.length}'),
                  _StatChip(label: 'Users', value: '${_users.length}'),
                ],
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildItemList(colors, _disasters, Icons.public, const Color(0xFFD84315)),
                _buildItemList(colors, _guidelines, Icons.health_and_safety_outlined, AppTheme.safeGreen),
                _buildItemList(colors, _announcements, Icons.notifications_active_outlined, AppTheme.warningAmber),
                _buildUsersList(theme, colors),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemList(ColorScheme colors, List<_AdminItem> items, IconData icon, Color accent) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          color: colors.surface,
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: accent.withValues(alpha: 0.12),
              child: Icon(icon, color: accent, size: 20),
            ),
            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text(item.subtitle),
            trailing: IconButton(
              tooltip: 'Delete entry',
              icon: const Icon(Icons.delete_outline, size: 20),
              onPressed: () => setState(() => items.removeAt(index)),
            ),
          ),
        );
      },
    );
  }

  Widget _buildUsersList(ThemeData theme, ColorScheme colors) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
      itemCount: _users.length,
      itemBuilder: (context, index) {
        final user = _users[index];
        return Card(
          color: colors.surface,
          margin: const EdgeInsets.only(bottom: 10),
          child: SwitchListTile(
            secondary: CircleAvatar(
              backgroundColor: colors.primaryContainer,
              child: Icon(Icons.person_outline, color: colors.onPrimaryContainer),
            ),
            title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text('${user.email} • ${user.role}'),
            value: user.active,
            onChanged: (value) {
              setState(() => _users[index] = user.copyWith(active: value));
            },
          ),
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}

class _AdminItem {
  const _AdminItem({required this.title, required this.subtitle});

  final String title;
  final String subtitle;
}

class _AdminUser {
  const _AdminUser({
    required this.name,
    required this.email,
    required this.role,
    required this.active,
  });

  final String name;
  final String email;
  final String role;
  final bool active;

  _AdminUser copyWith({bool? active}) {
    return _AdminUser(
      name: name,
      email: email,
      role: role,
      active: active ?? this.active,
    );
  }
}
