import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class CycloneSafetyScreen extends StatelessWidget {
  const CycloneSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Cyclone Safety')),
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
                  colors: [Color(0xFF311B92), Color(0xFF5E35B1)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.cyclone, color: Colors.white, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'CYCLONE AWARENESS',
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
                    'Cyclone Safety & Preparedness',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Understand cyclone warning stages, how to prepare your home, and the major risks to stay safe from.',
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
            const _CycloneInfoCard(
              icon: Icons.notifications_active_outlined,
              accent: AppTheme.warningAmber,
              title: 'Cyclone Warnings & Signs',
              bullets: [
                'Cyclone Watch: Conditions may develop within 48 hours—review your plan and supplies.',
                'Cyclone Warning: Severe winds and heavy rain expected within 24 hours—prepare to shelter or evacuate.',
                'Natural signs: Rapidly falling barometric pressure, darkening clouds, rising ocean swells, and strong gusts.',
                'Monitor official weather bulletins, emergency SMS alerts, and battery-powered radio.',
              ],
            ),
            const SizedBox(height: 12),
            const _CycloneInfoCard(
              icon: Icons.build_outlined,
              accent: AppTheme.seed,
              title: 'Preparation Methods',
              bullets: [
                'Bring loose outdoor items inside, trim weak branches, and secure or shutter glass windows.',
                'Charge phones and power banks; stock a 3-day emergency kit with water, food, medicines, and a flashlight.',
                'Keep vehicles fueled, store documents in waterproof pouches, and locate the nearest cyclone shelter.',
                'Disconnect non-essential appliances before peak winds arrive to prevent surge damage.',
              ],
            ),
            const SizedBox(height: 12),
            const _CycloneInfoCard(
              icon: Icons.dangerous_outlined,
              accent: AppTheme.alertRed,
              title: 'Possible Risks & Hazards',
              bullets: [
                'Extreme winds that can damage roofs, uproot trees, and turn loose items into flying debris.',
                'Coastal storm surges and torrential rainfall leading to severe flooding.',
                'Downed power lines, prolonged electricity outages, and disrupted mobile networks.',
                'Blocked roads and delayed emergency services after landfall.',
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Before, During & After a Cyclone',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Step-by-step instructions to stay safe through every stage',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            const _CycloneInfoCard(
              icon: Icons.checklist_outlined,
              accent: AppTheme.seed,
              title: 'Before a Cyclone',
              bullets: [
                'Monitor official weather forecasts and follow early evacuation orders promptly.',
                'Secure or move loose outdoor items inside, and board or shutter glass windows.',
                'Stock a 3-day emergency kit, fill drinking water containers, and charge power banks.',
                'Keep important documents in a waterproof pouch and fuel vehicles if safe.',
              ],
            ),
            const SizedBox(height: 12),
            const _CycloneInfoCard(
              icon: Icons.directions_run_outlined,
              accent: AppTheme.warningAmber,
              title: 'During a Cyclone',
              bullets: [
                'Stay indoors in the strongest interior room away from windows and glass doors.',
                'Turn off gas lines and unplug non-essential electrical appliances.',
                'Listen to a battery-powered radio for official updates and alerts.',
                'Do NOT go outside during the calm eye of the storm—winds can return suddenly.',
              ],
            ),
            const SizedBox(height: 12),
            const _CycloneInfoCard(
              icon: Icons.cleaning_services_outlined,
              accent: AppTheme.safeGreen,
              title: 'After a Cyclone',
              bullets: [
                'Wait for official all-clear announcements before leaving your shelter or home.',
                'Stay away from downed power lines, damaged buildings, and floodwaters.',
                'Wear sturdy shoes and gloves when clearing debris; document damage for insurance.',
                'Use boiled or bottled water until local drinking water is declared safe.',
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
                  Icon(Icons.home_outlined, color: colors.onPrimaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Stay Indoors & Away from Windows',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Shelter in the strongest interior room until authorities announce the storm has passed. Do not go outside during the calm eye of the cyclone.',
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

class _CycloneInfoCard extends StatelessWidget {
  const _CycloneInfoCard({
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
