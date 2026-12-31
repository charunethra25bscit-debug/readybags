import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EarthquakeSafetyScreen extends StatelessWidget {
  const EarthquakeSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Earthquake Safety')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFBF360C), Color(0xFFD84315)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.public, color: Colors.white, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'SEISMIC AWARENESS',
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
                    'Earthquake Safety & Awareness',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Learn what causes earthquakes, their possible effects, and essential precautions to stay safe.',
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
            const _EarthquakeInfoCard(
              icon: Icons.layers_outlined,
              accent: Color(0xFFD84315),
              title: 'Causes of Earthquakes',
              bullets: [
                'Sudden movement of tectonic plates sliding or colliding along fault lines.',
                'Release of built-up stress in the Earth\'s crust as seismic waves.',
                'Volcanic activity and magma movement beneath the surface.',
                'Human activities such as deep mining or large reservoir impoundment.',
              ],
            ),
            const SizedBox(height: 12),
            const _EarthquakeInfoCard(
              icon: Icons.warning_amber_rounded,
              accent: AppTheme.warningAmber,
              title: 'Effects of Earthquakes',
              bullets: [
                'Intense ground shaking that can crack walls or collapse unsafe structures.',
                'Damage to roads, bridges, pipelines, and essential communication networks.',
                'Gas leaks, fires, power outages, and ruptured water mains.',
                'Secondary hazards including aftershocks, landslides, and coastal tsunamis.',
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Before, During & After an Earthquake',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Simple instructions to protect every family member',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            const _EarthquakeInfoCard(
              icon: Icons.checklist_outlined,
              accent: AppTheme.seed,
              title: 'Before an Earthquake',
              bullets: [
                'Practice Drop, Cover & Hold On with children and elderly family members.',
                'Anchor heavy furniture, mirrors, and appliances so they cannot fall.',
                'Keep a flashlight, sturdy shoes, and an emergency bag near the bedroom.',
                'Agree on a safe outdoor meeting spot and out-of-area family contact.',
              ],
            ),
            const SizedBox(height: 12),
            const _EarthquakeInfoCard(
              icon: Icons.directions_run_outlined,
              accent: AppTheme.warningAmber,
              title: 'During an Earthquake',
              bullets: [
                'Indoors: Stay inside, drop low, cover your head under a sturdy table, and hold on.',
                'Stay away from glass windows, hanging lights, shelves, and elevators.',
                'Outdoors: Guide family to an open spot away from buildings, trees, and wires.',
                'In a vehicle: Pull over safely away from bridges, overpasses, and power lines.',
              ],
            ),
            const SizedBox(height: 12),
            const _EarthquakeInfoCard(
              icon: Icons.family_restroom_outlined,
              accent: AppTheme.safeGreen,
              title: 'After an Earthquake',
              bullets: [
                'Check everyone for injuries first and provide basic first aid if needed.',
                'Leave damaged buildings calmly and watch out for falling debris and aftershocks.',
                'If you smell gas, shut off the valve, open windows, and move everyone outside.',
                'Use text messages to check in with relatives so emergency lines stay free.',
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.health_and_safety_outlined, color: colors.onPrimaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Drop, Cover & Hold On',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Most earthquake injuries happen from falling objects. Stay low, protect your head and neck, and wait until shaking stops.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onPrimaryContainer,
                            height: 1.35,
                          ),
                        ),
                      ],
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

class _EarthquakeInfoCard extends StatelessWidget {
  const _EarthquakeInfoCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.bullets,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: accent, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...bullets.map(
              (text) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6, right: 8),
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        text,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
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
