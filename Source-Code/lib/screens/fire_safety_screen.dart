import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FireSafetyScreen extends StatelessWidget {
  const FireSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Fire Safety')),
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
                  colors: [Color(0xFFB71C1C), Color(0xFFE53935)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.local_fire_department, color: Colors.white, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'FIRE AWARENESS',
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
                    'Fire Safety & Prevention',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Practical fire prevention methods to reduce hazards at home, in kitchens, and around electrical equipment.',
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
            const _FireInfoCard(
              icon: Icons.kitchen_outlined,
              accent: AppTheme.alertRed,
              title: 'Kitchen & Home Prevention',
              bullets: [
                'Never leave cooking unattended; turn off stoves and ovens immediately after use.',
                'Keep dish towels, paper products, and curtains away from open flames and burners.',
                'Keep space heaters at least 1 meter away from furniture, bedding, and drapes.',
                'Extinguish candles and incense before leaving the room or going to sleep.',
              ],
            ),
            const SizedBox(height: 12),
            const _FireInfoCard(
              icon: Icons.electrical_services_outlined,
              accent: AppTheme.warningAmber,
              title: 'Electrical Fire Prevention',
              bullets: [
                'Avoid overloading power strips, sockets, or extension cords.',
                'Replace frayed, cracked, or overheated cables immediately.',
                'Do not run electrical cords under rugs, carpets, or heavy furniture.',
                'Unplug small appliances when not in use and inspect faulty outlets promptly.',
              ],
            ),
            const SizedBox(height: 12),
            const _FireInfoCard(
              icon: Icons.fire_extinguisher_outlined,
              accent: AppTheme.safeGreen,
              title: 'Detection & Preparedness',
              bullets: [
                'Install smoke alarms on every floor; test monthly and replace batteries yearly.',
                'Keep an ABC multipurpose fire extinguisher accessible and learn PASS (Pull, Aim, Squeeze, Sweep).',
                'Store flammable liquids (fuel, solvents, aerosols) safely away from heat sources.',
                'Keep hallways, staircases, and exit doors clear and unobstructed at all times.',
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Emergency Actions During a Fire',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Follow these steps immediately if a fire breaks out',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            const _FireInfoCard(
              icon: Icons.directions_run_outlined,
              accent: AppTheme.alertRed,
              title: 'Immediate Evacuation Steps',
              bullets: [
                'Raise the alarm immediately, alert everyone nearby, and evacuate without collecting belongings.',
                'Stay low and crawl under smoke to breathe cleaner air near the floor.',
                'Feel closed doors with the back of your hand before opening—if hot, use another exit.',
                'Always use staircases, never elevators, and close doors behind you to slow the fire.',
              ],
            ),
            const SizedBox(height: 12),
            const _FireInfoCard(
              icon: Icons.sos_outlined,
              accent: AppTheme.warningAmber,
              title: 'If Trapped or Clothes Catch Fire',
              bullets: [
                'If clothes catch fire: Stop immediately, Drop to the ground, cover your face, and Roll to smother flames.',
                'If trapped: Close the door, seal gaps with wet cloths/towels to block smoke, and signal from a window.',
                'Once outside, move to a safe assembly point and call 101 or 112. Do not re-enter the building.',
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
                  Icon(Icons.phone_in_talk, color: colors.onPrimaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Emergency Fire Helpline: 101',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'If clothes catch fire, remember: Stop, Drop, and Roll. Evacuate immediately and call 101 or 112 from a safe location.',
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

class _FireInfoCard extends StatelessWidget {
  const _FireInfoCard({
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
