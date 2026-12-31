import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'cyclone_safety_screen.dart';
import 'disaster_awareness_screen.dart';
import 'documents_screen.dart';
import 'earthquake_safety_screen.dart';
import 'emergency_bag_screen.dart';
import 'emergency_contacts_screen.dart';
import 'evacuation_guide_screen.dart';
import 'family_planner_screen.dart';
import 'fire_safety_screen.dart';
import 'flood_safety_screen.dart';
import 'quiz_screen.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Preparedness Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        children: [
          Card(
            color: colors.surface,
            child: const ListTile(
              leading: Icon(Icons.backpack_outlined),
              title: Text(
                'Before an Emergency',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                'Assemble a 72-hour kit, back up important documents, and plan two evacuation routes.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: colors.surface,
            child: const ListTile(
              leading: Icon(Icons.health_and_safety_outlined),
              title: Text(
                'During an Emergency',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                'Follow official advisories, stay clear of hazards, and check on vulnerable neighbors.',
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(Icons.water_drop_outlined, color: Color(0xFF0277BD)),
              const SizedBox(width: 8),
              Text(
                'Food & Drinking Water',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Essential supplies to sustain your household during emergencies',
            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          _SupplySectionCard(
            icon: Icons.water_drop,
            accent: const Color(0xFF0277BD),
            title: 'Drinking Water Essentials',
            bullets: const [
              'Store at least 4 liters (1 gallon) per person per day for 3 days.',
              'Keep extra water for hot weather, infants, and medical needs.',
              'Use sealed, food-grade containers stored in a cool, dark place and rotate every 6 months.',
              'Keep a backup purification method (boiling, purification tablets, or portable filter).',
            ],
          ),
          const SizedBox(height: 12),
          _SupplySectionCard(
            icon: Icons.restaurant,
            accent: AppTheme.warningAmber,
            title: 'Emergency Food Supplies',
            bullets: const [
              'Pack a 3-day supply of non-perishable, ready-to-eat foods (canned meals, energy bars, nuts, dried fruit, crackers).',
              'Include a manual can opener, basic utensils, and resealable bags.',
              'Avoid overly salty foods since they increase thirst and water consumption.',
              'Account for special needs such as baby formula, dietary restrictions, and pet food.',
            ],
          ),
          const SizedBox(height: 12),
          _SupplySectionCard(
            icon: Icons.inventory_2_outlined,
            accent: AppTheme.safeGreen,
            title: 'Storage & Safety Tips',
            bullets: const [
              'Label all food and water with purchase and expiry dates.',
              'Store supplies off the floor to protect them from potential floodwater.',
              'During power outages, consume perishable items first, then shelf-stable rations.',
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(Icons.medical_services_outlined, color: AppTheme.alertRed),
              const SizedBox(width: 8),
              Text(
                'First Aid Kit',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Basic medical supplies to treat minor injuries during emergencies',
            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          const _SupplySectionCard(
            icon: Icons.healing_outlined,
            accent: AppTheme.alertRed,
            title: 'Wound Care & Bandages',
            bullets: [
              'Assorted sterile adhesive bandages, gauze pads, and medical tape.',
              'Elastic crepe bandage for sprains, strains, and compression.',
              'Antiseptic wipes, antiseptic cream/solution, and sterile saline rinse.',
            ],
          ),
          const SizedBox(height: 12),
          const _SupplySectionCard(
            icon: Icons.medication_outlined,
            accent: AppTheme.seed,
            title: 'Essential Medicines',
            bullets: [
              'At least a 7-day reserve of personal prescription medications with a dosage list.',
              'Over-the-counter pain relievers, fever reducers, antihistamines, and oral rehydration salts (ORS).',
              'Burn gel/dressing, anti-itch cream, and anti-diarrheal medicine.',
            ],
          ),
          const SizedBox(height: 12),
          const _SupplySectionCard(
            icon: Icons.medical_information_outlined,
            accent: Color(0xFF5E35B1),
            title: 'Tools & Protection',
            bullets: [
              'Disposable nitrile gloves, face masks, and alcohol-based hand sanitizer.',
              'Blunt-tip scissors, tweezers, safety pins, and a digital thermometer.',
              'Emergency thermal blanket and a printed first aid instruction card.',
            ],
          ),
          const SizedBox(height: 12),
          const _SupplySectionCard(
            icon: Icons.event_repeat_outlined,
            accent: AppTheme.safeGreen,
            title: 'Maintaining Your Medical Kit',
            bullets: [
              'Inspect the kit every 6 months and immediately after each use.',
              'Check expiry dates and replace outdated medicines, wipes, and sterile dressings.',
              'Restock used supplies promptly and update your prescription dosage list.',
              'Store in a cool, dry, clearly labeled spot that adults can reach quickly.',
              'Test thermometer/penlight batteries and keep items sealed in waterproof pouches.',
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(Icons.checkroom_outlined, color: Color(0xFF00796B)),
              const SizedBox(width: 8),
              Text(
                'Clothing & Personal Hygiene',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Extra clothes, blankets, soap, masks, and sanitation essentials',
            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          const _SupplySectionCard(
            icon: Icons.checkroom,
            accent: Color(0xFF00796B),
            title: 'Extra Clothes & Blankets',
            bullets: [
              'Pack a complete change of weather-appropriate clothing per person (shirts, pants, undergarments, and socks).',
              'Include sturdy closed-toe shoes, a waterproof raincoat or poncho, and a warm hat.',
              'Add sleeping bags, warm blankets, or compact emergency thermal blankets for shelter stays.',
            ],
          ),
          const SizedBox(height: 12),
          const _SupplySectionCard(
            icon: Icons.clean_hands_outlined,
            accent: Color(0xFF0288D1),
            title: 'Personal Hygiene & Sanitation',
            bullets: [
              'Soap (bar or liquid), alcohol-based hand sanitizer, and wet wipes for clean hands.',
              'Face masks (N95 or surgical) to guard against dust, smoke, and infections.',
              'Toothbrush, toothpaste, compact towel, feminine hygiene products, and tissues.',
              'Toilet paper, heavy-duty garbage bags, and disinfectant wipes for sanitation.',
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EmergencyBagScreen()),
              );
            },
            icon: const Icon(Icons.checklist),
            label: const Text('Open Emergency Bag Checklist'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ImportantDocumentsScreen()),
              );
            },
            icon: const Icon(Icons.description_outlined),
            label: const Text('Open Important Documents Checklist'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FamilyPlannerScreen()),
              );
            },
            icon: const Icon(Icons.family_restroom_outlined),
            label: const Text('Open Family Bag Planner'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FloodSafetyScreen()),
              );
            },
            icon: const Icon(Icons.water_drop_outlined),
            label: const Text('Flood Safety Information'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EarthquakeSafetyScreen()),
              );
            },
            icon: const Icon(Icons.public),
            label: const Text('Earthquake Safety Information'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const CycloneSafetyScreen()),
              );
            },
            icon: const Icon(Icons.cyclone),
            label: const Text('Cyclone Safety Information'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FireSafetyScreen()),
              );
            },
            icon: const Icon(Icons.local_fire_department_outlined),
            label: const Text('Fire Safety Information'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EvacuationGuideScreen()),
              );
            },
            icon: const Icon(Icons.directions_run_outlined),
            label: const Text('Emergency Evacuation Guide'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EmergencyContactsScreen()),
              );
            },
            icon: const Icon(Icons.contact_phone_outlined),
            label: const Text('Emergency Contacts'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const DisasterAwarenessScreen()),
              );
            },
            icon: const Icon(Icons.menu_book_outlined),
            label: const Text('Disaster Awareness Hub'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const QuizScreen()),
              );
            },
            icon: const Icon(Icons.quiz_outlined),
            label: const Text('Take Preparedness Quiz'),
          ),
        ],
      ),
    );
  }
}

class _SupplySectionCard extends StatelessWidget {
  const _SupplySectionCard({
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
                        decoration: BoxDecoration(
                          color: accent,
                          shape: BoxShape.circle,
                        ),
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
