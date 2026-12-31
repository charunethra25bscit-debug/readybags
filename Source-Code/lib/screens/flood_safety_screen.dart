import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FloodSafetyScreen extends StatelessWidget {
  const FloodSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Flood Safety Information')),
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
                  colors: [Color(0xFF01579B), Color(0xFF0288D1)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.water_drop, color: Colors.white, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'FLOOD AWARENESS',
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
                    'Flood Safety & Awareness',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Understand what causes floods, spot early warning signs, and protect your community from flood hazards.',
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
            const _InfoCard(
              icon: Icons.cloud_queue,
              accent: Color(0xFF0277BD),
              title: 'Common Causes of Floods',
              bullets: [
                'Heavy or prolonged rainfall that exceeds soil absorption capacity.',
                'Overflowing rivers, lakes, or sudden dam and levee releases.',
                'Coastal storm surges and unusually high tides during cyclones.',
                'Rapid snowmelt and blocked urban stormwater drains.',
              ],
            ),
            const SizedBox(height: 12),
            const _InfoCard(
              icon: Icons.warning_amber_rounded,
              accent: AppTheme.warningAmber,
              title: 'Early Warning Signs',
              bullets: [
                'Continuous downpours or steadily rising water in nearby rivers and drains.',
                'Muddy, fast-moving runoff or floating debris in usually calm streams.',
                'Pooling water across low-lying roads, underpasses, or basement seepage.',
                'Official weather watches, flood warnings, and community evacuation sirens.',
              ],
            ),
            const SizedBox(height: 12),
            const _InfoCard(
              icon: Icons.dangerous_outlined,
              accent: AppTheme.alertRed,
              title: 'Possible Dangers to Communities',
              bullets: [
                'Fast-moving floodwaters that can knock down people and sweep away vehicles.',
                'Contaminated drinking water leading to waterborne illnesses.',
                'Downed power lines, damaged gas pipes, and electrocution hazards.',
                'Damage to homes, roads, bridges, crops, and blocked emergency access.',
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Before, During & After a Flood',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Practical precautions to protect people and belongings',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            const _InfoCard(
              icon: Icons.checklist_outlined,
              accent: AppTheme.seed,
              title: 'Before a Flood',
              bullets: [
                'Keep an emergency bag, drinking water, and waterproof document pouch ready.',
                'Move valuables, electronics, and chemicals to upper shelves or higher floors.',
                'Clear roof gutters and drains, and know your nearest evacuation shelter.',
                'Learn how to shut off your home\'s main electricity, gas, and water valves.',
              ],
            ),
            const SizedBox(height: 12),
            const _InfoCard(
              icon: Icons.directions_run_outlined,
              accent: AppTheme.warningAmber,
              title: 'During a Flood',
              bullets: [
                'Evacuate immediately to higher ground when advised by local authorities.',
                'Never walk, swim, or drive through moving or standing floodwater.',
                'Stay away from downed power lines, electrical outlets, and flooded basements.',
                'Monitor official radio or mobile alerts and conserve phone battery power.',
              ],
            ),
            const SizedBox(height: 12),
            const _InfoCard(
              icon: Icons.cleaning_services_outlined,
              accent: AppTheme.safeGreen,
              title: 'After a Flood',
              bullets: [
                'Return home only after authorities declare the area safe.',
                'Document property damage with photos before cleaning for insurance claims.',
                'Wear boots and gloves while cleaning; disinfect mud-covered surfaces.',
                'Boil tap water or use bottled water until local supplies are declared safe.',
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
                  Icon(Icons.shield_outlined, color: colors.onPrimaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Turn Around, Don\'t Drown',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Move to higher ground immediately if water rises. Never walk, swim, or drive through floodwaters.',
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

class _InfoCard extends StatelessWidget {
  const _InfoCard({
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
