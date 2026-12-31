import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'cyclone_safety_screen.dart';
import 'earthquake_safety_screen.dart';
import 'fire_safety_screen.dart';
import 'flood_safety_screen.dart';

class DisasterAwarenessScreen extends StatelessWidget {
  const DisasterAwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Disaster Awareness')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [colors.primary, const Color(0xFF16697A)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.menu_book, color: Colors.white, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'COMMUNITY EDUCATION',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Disaster Awareness Hub',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Learn about different natural disasters and how they affect homes, health, infrastructure, and communities.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _DisasterCard(
              icon: Icons.water_drop_outlined,
              accent: const Color(0xFF0277BD),
              title: 'Floods',
              summary: 'Overflow of water onto normally dry land from heavy rain, rivers, or storm surges.',
              effects: 'Displaced families, contaminated drinking water, waterborne illness, and damaged roads/crops.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FloodSafetyScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _DisasterCard(
              icon: Icons.public,
              accent: const Color(0xFFD84315),
              title: 'Earthquakes',
              summary: 'Sudden ground shaking caused by tectonic plate movement along fault lines.',
              effects: 'Damaged buildings and bridges, utility disruptions, gas leaks, aftershocks, and landslides.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EarthquakeSafetyScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _DisasterCard(
              icon: Icons.cyclone,
              accent: const Color(0xFF5E35B1),
              title: 'Cyclones & Severe Storms',
              summary: 'Rotating tropical storm systems bringing destructive winds and torrential rainfall.',
              effects: 'Roof damage, uprooted trees, coastal flooding, power blackouts, and blocked roads.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const CycloneSafetyScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _DisasterCard(
              icon: Icons.local_fire_department_outlined,
              accent: AppTheme.alertRed,
              title: 'Wildfires & Urban Fires',
              summary: 'Rapidly spreading fires fueled by dry weather, heat, or electrical/kitchen hazards.',
              effects: 'Hazardous smoke, poor air quality, property loss, injuries, and urgent evacuations.',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FireSafetyScreen()),
              ),
            ),
            const SizedBox(height: 12),
            const _DisasterCard(
              icon: Icons.wb_sunny_outlined,
              accent: AppTheme.warningAmber,
              title: 'Heatwaves',
              summary: 'Prolonged periods of excessively high temperatures and humidity.',
              effects: 'Heat exhaustion or heatstroke, higher electricity demand, water shortages, and crop stress.',
            ),
            const SizedBox(height: 12),
            const _DisasterCard(
              icon: Icons.terrain_outlined,
              accent: Color(0xFF5D4037),
              title: 'Landslides',
              summary: 'Sudden downward movement of rock, soil, and debris on steep slopes.',
              effects: 'Buried roads and homes, damaged pipelines, and temporarily isolated hill communities.',
            ),
            const SizedBox(height: 22),
            Text(
              'Educational Safety Tips & Prevention',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Key habits to prepare your household for any disaster',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            const _TipRowCard(
              icon: Icons.notifications_active_outlined,
              accent: AppTheme.warningAmber,
              title: 'Stay Informed Early',
              detail: 'Enable official weather alerts, follow verified local authorities, and keep a battery-powered radio ready.',
            ),
            const SizedBox(height: 10),
            const _TipRowCard(
              icon: Icons.home_repair_service_outlined,
              accent: AppTheme.seed,
              title: 'Strengthen Your Home',
              detail: 'Clear drains before monsoons, anchor heavy furniture, install smoke alarms, and inspect wiring regularly.',
            ),
            const SizedBox(height: 10),
            const _TipRowCard(
              icon: Icons.groups_outlined,
              accent: AppTheme.safeGreen,
              title: 'Practice Your Family Plan',
              detail: 'Run simple drills twice a year so everyone knows safe spots, exits, meeting points, and emergency numbers.',
            ),
          ],
        ),
      ),
    );
  }
}

class _TipRowCard extends StatelessWidget {
  const _TipRowCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: accent, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    detail,
                    style: theme.textTheme.bodySmall?.copyWith(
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

class _DisasterCard extends StatelessWidget {
  const _DisasterCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.summary,
    required this.effects,
    this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String summary;
  final String effects;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accent),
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
                            title,
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                        if (onTap != null)
                          Icon(Icons.arrow_forward_ios, size: 14, color: colors.onSurfaceVariant),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      summary,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Community effects: $effects',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w600,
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
