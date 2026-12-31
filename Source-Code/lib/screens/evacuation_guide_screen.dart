import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EvacuationGuideScreen extends StatefulWidget {
  const EvacuationGuideScreen({super.key});

  @override
  State<EvacuationGuideScreen> createState() => _EvacuationGuideScreenState();
}

class _EvacuationGuideScreenState extends State<EvacuationGuideScreen> {
  final _primaryMeetingController = TextEditingController();
  final _backupMeetingController = TextEditingController();
  final _contactController = TextEditingController();

  String _travelMode = 'Personal Vehicle';
  bool _planSaved = false;

  static const List<String> _travelModes = [
    'Personal Vehicle',
    'Public Transit',
    'Carpool with Neighbor',
    'Walking Route',
  ];

  @override
  void dispose() {
    _primaryMeetingController.dispose();
    _backupMeetingController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  void _savePlan() {
    setState(() => _planSaved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Evacuation plan saved for your household.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Evacuation Guide')),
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
                  colors: [colors.primary, const Color(0xFF00695C)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.directions_run, color: Colors.white, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'SAFE EVACUATION',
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
                    'Emergency Evacuation Guide',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Clear steps to leave dangerous areas calmly, protect your family, and reach designated safe shelters.',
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
            const _EvacuationStepCard(
              icon: Icons.backpack_outlined,
              accent: AppTheme.seed,
              title: '1. Prepare Before Leaving',
              bullets: [
                'Follow official evacuation orders immediately—do not wait until routes close.',
                'Grab your 72-hour emergency bag, medicines, waterproof documents, and phone/power bank.',
                'Turn off gas, water, and main electricity switches only if you have time and it is safe.',
                'Lock doors and windows quickly if safe to do so.',
              ],
            ),
            const SizedBox(height: 12),
            const _EvacuationStepCard(
              icon: Icons.alt_route_outlined,
              accent: AppTheme.warningAmber,
              title: '2. Choose a Safe Route',
              bullets: [
                'Follow marked evacuation routes and directions from emergency responders.',
                'Avoid flooded roads, damaged bridges, steep landslide areas, and downed power lines.',
                'Keep a backup route in mind in case your primary road is blocked.',
                'Never attempt to drive or walk through moving floodwater or heavy smoke.',
              ],
            ),
            const SizedBox(height: 12),
            const _EvacuationStepCard(
              icon: Icons.location_on_outlined,
              accent: AppTheme.safeGreen,
              title: '3. Travel Safely & Check In',
              bullets: [
                'Keep family members together and wear sturdy closed-toe shoes.',
                'Assist children, elderly relatives, people with disabilities, and neighbors needing help.',
                'Bring pets on a leash or in a carrier if allowed at the shelter.',
                'Send a brief SMS to your out-of-area family contact once you arrive safely.',
              ],
            ),
            const SizedBox(height: 22),
            Text(
              'Evacuation Planning',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Identify safe meeting points and emergency travel arrangements',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 10),
            Card(
              color: colors.surface,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _primaryMeetingController,
                      decoration: const InputDecoration(
                        labelText: 'Primary Safe Meeting Point',
                        hintText: 'e.g., Community Hall / Central Park',
                        prefixIcon: Icon(Icons.place_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _backupMeetingController,
                      decoration: const InputDecoration(
                        labelText: 'Backup Meeting Point',
                        hintText: 'Outside your immediate neighborhood',
                        prefixIcon: Icon(Icons.flag_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _travelMode,
                      decoration: const InputDecoration(
                        labelText: 'Emergency Travel Arrangement',
                        prefixIcon: Icon(Icons.directions_car_outlined),
                        border: OutlineInputBorder(),
                      ),
                      items: _travelModes
                          .map((mode) => DropdownMenuItem(value: mode, child: Text(mode)))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _travelMode = value);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _contactController,
                      decoration: const InputDecoration(
                        labelText: 'Out-of-Area Family Contact',
                        hintText: 'Name & phone number',
                        prefixIcon: Icon(Icons.contact_phone_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: _savePlan,
                      icon: const Icon(Icons.save_outlined),
                      label: Text(_planSaved ? 'Update Evacuation Plan' : 'Save Evacuation Plan'),
                    ),
                  ],
                ),
              ),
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
                          'Leave Early, Follow Official Routes',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'If trapped or needing rescue during evacuation, call National Emergency 112 or Disaster Helpline 1078.',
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

class _EvacuationStepCard extends StatelessWidget {
  const _EvacuationStepCard({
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
