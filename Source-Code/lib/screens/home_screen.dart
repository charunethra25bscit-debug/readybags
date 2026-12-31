import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<_KitItem> _kitItems = [
    _KitItem(
      title: 'Water & Non-Perishable Food',
      subtitle: 'At least 3 days supply (4L per person/day)',
      checked: true,
    ),
    _KitItem(
      title: 'First Aid Kit & Medications',
      subtitle: 'Bandages, antiseptic, prescriptions & pain relievers',
      checked: true,
    ),
    _KitItem(
      title: 'Flashlight & Extra Batteries',
      subtitle: 'LED torch, whistle, and waterproof matches',
      checked: false,
    ),
    _KitItem(
      title: 'Important Documents & Cash',
      subtitle: 'IDs, insurance copies & small bills in a waterproof pouch',
      checked: false,
    ),
    _KitItem(
      title: 'Power Bank & Emergency Radio',
      subtitle: 'Fully charged backup battery & battery-powered radio',
      checked: false,
    ),
  ];

  static const List<_HazardGuide> _hazardGuides = [
    _HazardGuide(
      title: 'Earthquake',
      action: 'Drop, Cover & Hold On',
      detail: 'Stay away from glass and heavy furniture. Move to an open area once shaking stops.',
      icon: Icons.public,
      accent: Color(0xFFD84315),
    ),
    _HazardGuide(
      title: 'Flood',
      action: 'Move to Higher Ground',
      detail: 'Never walk or drive through floodwaters. Shut off main power if water enters.',
      icon: Icons.water_drop,
      accent: Color(0xFF0277BD),
    ),
    _HazardGuide(
      title: 'Fire',
      action: 'Stay Low & Evacuate',
      detail: 'Crawl under smoke, test doors for heat before opening, and use stairs—never elevators.',
      icon: Icons.local_fire_department,
      accent: Color(0xFFC62828),
    ),
    _HazardGuide(
      title: 'Severe Storm',
      action: 'Shelter Indoors',
      detail: 'Secure loose outdoor items, stay away from windows, and monitor official weather alerts.',
      icon: Icons.thunderstorm,
      accent: Color(0xFF5E35B1),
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
                    Icon(Icons.emergency, color: AppTheme.alertRed),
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
                  'Keep these numbers saved and accessible even offline.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16),
                const _HelplineTile(
                  label: 'National Emergency',
                  number: '112',
                  icon: Icons.phone_in_talk,
                  accent: AppTheme.alertRed,
                ),
                const _HelplineTile(
                  label: 'Disaster Management Helpline',
                  number: '1078',
                  icon: Icons.support_agent,
                  accent: Color(0xFF0F4C5C),
                ),
                const _HelplineTile(
                  label: 'Ambulance & Medical',
                  number: '108',
                  icon: Icons.medical_services,
                  accent: Color(0xFF2E7D32),
                ),
                const _HelplineTile(
                  label: 'Fire & Rescue',
                  number: '101',
                  icon: Icons.local_fire_department,
                  accent: Color(0xFFED6C02),
                ),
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
    final readyCount = _kitItems.where((item) => item.checked).length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          _buildHeader(context, colors),
          const SizedBox(height: 18),
          _buildWelcomeHero(context, colors),
          const SizedBox(height: 16),
          _buildNearbyAlertPreview(context, colors),
          const SizedBox(height: 20),
          _SectionTitle(
            title: 'Quick Navigation',
            subtitle: 'Jump directly to essential tools',
          ),
          const SizedBox(height: 12),
          _buildNavigationGrid(context, colors),
          const SizedBox(height: 26),
          _SectionTitle(
            title: 'Emergency Preparedness',
            subtitle: '72-hour survival kit ($readyCount of ${_kitItems.length} ready)',
            trailing: TextButton(
              onPressed: () => widget.onNavigate(4),
              child: const Text('Full Guide'),
            ),
          ),
          const SizedBox(height: 10),
          _buildPreparednessChecklist(context, colors, readyCount),
          const SizedBox(height: 24),
          const _SectionTitle(
            title: 'Hazard Action Cards',
            subtitle: 'Immediate steps when a disaster strikes',
          ),
          const SizedBox(height: 12),
          ..._hazardGuides.map(
            (guide) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _HazardCard(
                guide: guide,
                onTap: () => widget.onNavigate(4),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildReadinessBanner(context, colors),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ColorScheme colors) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(Icons.shield_outlined, color: colors.onPrimaryContainer, size: 26),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SafeGuard',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
              ),
              Text(
                'Disaster Management & Response',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
        IconButton.filledTonal(
          tooltip: 'Sign In',
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
            );
          },
          icon: const Icon(Icons.login),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          tooltip: 'Register',
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const RegisterScreen()),
            );
          },
          icon: const Icon(Icons.person_add_outlined),
        ),
        const SizedBox(width: 8),
        FilledButton.tonalIcon(
          onPressed: () => _showEmergencyContacts(context),
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.alertRed.withValues(alpha: 0.12),
            foregroundColor: AppTheme.alertRed,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          ),
          icon: const Icon(Icons.sos, size: 18),
          label: const Text('SOS', style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }

  Widget _buildNearbyAlertPreview(BuildContext context, ColorScheme colors) {
    return Card(
      color: AppTheme.warningAmber.withValues(alpha: 0.12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => widget.onNavigate(2),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.warningAmber.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.notifications_active_outlined,
                  color: AppTheme.warningAmber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nearby Emergency Notifications',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Heavy Rainfall Advisory (3.2 km) • High-Wind Watch (12 km)',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => widget.onNavigate(2),
                child: const Text('View All'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeHero(BuildContext context, ColorScheme colors) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.primary,
            const Color(0xFF16697A),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_user, color: Colors.white, size: 14),
                SizedBox(width: 6),
                Text(
                  'PREPAREDNESS HUB',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Welcome to SafeGuard',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Stay informed, locate nearby shelters, and keep your household ready before, during, and after an emergency.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: () => widget.onNavigate(2),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: colors.primary,
                ),
                icon: const Icon(Icons.warning_amber_rounded, size: 18),
                label: const Text('View Alerts'),
              ),
              OutlinedButton.icon(
                onPressed: () => widget.onNavigate(4),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.55)),
                ),
                icon: const Icon(Icons.menu_book_outlined, size: 18),
                label: const Text('Safety Guide'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationGrid(BuildContext context, ColorScheme colors) {
    final links = [
      _NavLinkData(
        title: 'Active Alerts',
        subtitle: 'Live warnings & advisories',
        icon: Icons.notifications_active_outlined,
        accent: AppTheme.warningAmber,
        onTap: () => widget.onNavigate(2),
      ),
      _NavLinkData(
        title: 'Safe Shelters',
        subtitle: 'Nearby relief centers',
        icon: Icons.location_on_outlined,
        accent: AppTheme.safeGreen,
        onTap: () => widget.onNavigate(3),
      ),
      _NavLinkData(
        title: 'Safety Guide',
        subtitle: 'Step-by-step checklists',
        icon: Icons.health_and_safety_outlined,
        accent: colors.primary,
        onTap: () => widget.onNavigate(4),
      ),
      _NavLinkData(
        title: 'Helplines',
        subtitle: '112, 1078 & rescue lines',
        icon: Icons.call_outlined,
        accent: AppTheme.alertRed,
        onTap: () => _showEmergencyContacts(context),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: links.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.45,
      ),
      itemBuilder: (context, index) => _NavLinkCard(data: links[index]),
    );
  }

  Widget _buildPreparednessChecklist(
    BuildContext context,
    ColorScheme colors,
    int readyCount,
  ) {
    final progress = readyCount / _kitItems.length;
    return Card(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: colors.surfaceContainerHighest,
                      color: AppTheme.safeGreen,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${(progress * 100).round()}%',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppTheme.safeGreen,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...List.generate(_kitItems.length, (index) {
              final item = _kitItems[index];
              return CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: item.checked,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    decoration: item.checked ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(
                  item.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                onChanged: (value) {
                  setState(() {
                    _kitItems[index] = item.copyWith(checked: value ?? false);
                  });
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildReadinessBanner(BuildContext context, ColorScheme colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.secondaryContainer.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: colors.onSecondaryContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Family Communication Plan',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onSecondaryContainer,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Agree on a safe neighborhood meeting point and an out-of-area contact in case local networks are congested.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSecondaryContainer,
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _NavLinkCard extends StatelessWidget {
  const _NavLinkCard({required this.data});

  final _NavLinkData data;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: data.onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: data.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(data.icon, color: data.accent, size: 20),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 14, color: colors.onSurfaceVariant),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  Text(
                    data.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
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

class _HazardCard extends StatelessWidget {
  const _HazardCard({required this.guide, required this.onTap});

  final _HazardGuide guide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: guide.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(guide.icon, color: guide.accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          guide.title,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: guide.accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            guide.action,
                            style: TextStyle(
                              color: guide.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      guide.detail,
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
      ),
    );
  }
}

class _HelplineTile extends StatelessWidget {
  const _HelplineTile({
    required this.label,
    required this.number,
    required this.icon,
    required this.accent,
  });

  final String label;
  final String number;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: accent.withValues(alpha: 0.12),
        child: Icon(icon, color: accent, size: 20),
      ),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          number,
          style: TextStyle(color: accent, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _NavLinkData {
  const _NavLinkData({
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

class _HazardGuide {
  const _HazardGuide({
    required this.title,
    required this.action,
    required this.detail,
    required this.icon,
    required this.accent,
  });

  final String title;
  final String action;
  final String detail;
  final IconData icon;
  final Color accent;
}

class _KitItem {
  const _KitItem({
    required this.title,
    required this.subtitle,
    required this.checked,
  });

  final String title;
  final String subtitle;
  final bool checked;

  _KitItem copyWith({bool? checked}) {
    return _KitItem(
      title: title,
      subtitle: subtitle,
      checked: checked ?? this.checked,
    );
  }
}
