import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FamilyPlannerScreen extends StatefulWidget {
  const FamilyPlannerScreen({super.key});

  @override
  State<FamilyPlannerScreen> createState() => _FamilyPlannerScreenState();
}

class _FamilyPlannerScreenState extends State<FamilyPlannerScreen> {
  int _adults = 2;
  int _children = 1;
  int _infants = 0;
  int _elderly = 0;
  int _pets = 0;

  int get _totalPeople => _adults + _children + _infants + _elderly;
  int get _waterLiters3Days => (_totalPeople * 4 * 3) + (_pets * 2 * 3);
  int get _foodMeals3Days => _totalPeople * 3 * 3;

  void _updateCount(String group, int delta) {
    setState(() {
      switch (group) {
        case 'adults':
          _adults = (_adults + delta).clamp(0, 20);
        case 'children':
          _children = (_children + delta).clamp(0, 20);
        case 'infants':
          _infants = (_infants + delta).clamp(0, 20);
        case 'elderly':
          _elderly = (_elderly + delta).clamp(0, 20);
        case 'pets':
          _pets = (_pets + delta).clamp(0, 20);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Family Bag Planner')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            _buildSummaryHero(colors),
            const SizedBox(height: 20),
            Text(
              'Household Members',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              'Adjust counts to calculate water, food, and tailored supplies.',
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 10),
            Card(
              color: colors.surface,
              child: Column(
                children: [
                  _MemberCounterTile(
                    icon: Icons.person_outline,
                    label: 'Adults',
                    subtitle: 'Ages 18–64',
                    count: _adults,
                    onDecrement: () => _updateCount('adults', -1),
                    onIncrement: () => _updateCount('adults', 1),
                  ),
                  const Divider(height: 1),
                  _MemberCounterTile(
                    icon: Icons.child_care_outlined,
                    label: 'Children',
                    subtitle: 'Ages 3–17',
                    count: _children,
                    onDecrement: () => _updateCount('children', -1),
                    onIncrement: () => _updateCount('children', 1),
                  ),
                  const Divider(height: 1),
                  _MemberCounterTile(
                    icon: Icons.baby_changing_station_outlined,
                    label: 'Infants & Toddlers',
                    subtitle: 'Under 3 years',
                    count: _infants,
                    onDecrement: () => _updateCount('infants', -1),
                    onIncrement: () => _updateCount('infants', 1),
                  ),
                  const Divider(height: 1),
                  _MemberCounterTile(
                    icon: Icons.elderly_outlined,
                    label: 'Elderly / Seniors',
                    subtitle: 'Ages 65+ or special care',
                    count: _elderly,
                    onDecrement: () => _updateCount('elderly', -1),
                    onIncrement: () => _updateCount('elderly', 1),
                  ),
                  const Divider(height: 1),
                  _MemberCounterTile(
                    icon: Icons.pets_outlined,
                    label: 'Pets',
                    subtitle: 'Dogs, cats, or companion animals',
                    count: _pets,
                    onDecrement: () => _updateCount('pets', -1),
                    onIncrement: () => _updateCount('pets', 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Recommended Supply Plan',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            _PlanGroupCard(
              icon: Icons.inventory_2_outlined,
              accent: colors.primary,
              title: 'Household Core Supplies',
              items: [
                '$_waterLiters3Days L drinking water for 3 days',
                '$_foodMeals3Days non-perishable meals/rations',
                'First aid kit, flashlights, extra batteries & power bank',
                'Waterproof pouch with IDs, insurance & emergency cash',
              ],
            ),
            if (_children > 0) ...[
              const SizedBox(height: 10),
              _PlanGroupCard(
                icon: Icons.child_care,
                accent: const Color(0xFF0288D1),
                title: 'Children\'s Needs ($_children)',
                items: const [
                  'Kid-friendly snacks, crackers & juice boxes',
                  'Extra clothes, warm layers & comfortable shoes',
                  'Child-dosage medicines & thermometer',
                  'Comfort toy, coloring book or small games',
                ],
              ),
            ],
            if (_infants > 0) ...[
              const SizedBox(height: 10),
              _PlanGroupCard(
                icon: Icons.baby_changing_station,
                accent: AppTheme.warningAmber,
                title: 'Infant & Toddler Care ($_infants)',
                items: const [
                  'Formula, baby food jars & feeding bottles',
                  'Diapers, wet wipes & diaper rash cream',
                  'Baby carrier/sling & extra blankets',
                  'Infant fever reducer & sterilizing wipes',
                ],
              ),
            ],
            if (_elderly > 0) ...[
              const SizedBox(height: 10),
              _PlanGroupCard(
                icon: Icons.elderly,
                accent: AppTheme.alertRed,
                title: 'Elderly & Medical Care ($_elderly)',
                items: const [
                  '7–14 day reserve of prescription medications',
                  'Spare eyeglasses, hearing aid batteries & mobility aids',
                  'Soft, easy-to-chew non-perishable foods',
                  'Printed medical history & emergency doctor contacts',
                ],
              ),
            ],
            if (_pets > 0) ...[
              const SizedBox(height: 10),
              _PlanGroupCard(
                icon: Icons.pets,
                accent: AppTheme.safeGreen,
                title: 'Pet Supplies ($_pets)',
                items: const [
                  '3-day pet food, collapsible bowls & extra water',
                  'Collar with ID tag, sturdy leash & travel carrier',
                  'Pet medications, vaccination records & waste bags',
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryHero(ColorScheme colors) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, const Color(0xFF16697A)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '3-Day Household Estimate',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$_totalPeople people${_pets > 0 ? ' + $_pets pet(s)' : ''} planned',
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _HeroStat(
                  label: 'Water (3 days)',
                  value: '${_waterLiters3Days}L',
                  icon: Icons.water_drop_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _HeroStat(
                  label: 'Meals (3 days)',
                  value: '$_foodMeals3Days',
                  icon: Icons.restaurant_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberCounterTile extends StatelessWidget {
  const _MemberCounterTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.count,
    required this.onDecrement,
    required this.onIncrement,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final int count;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: count > 0 ? onDecrement : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          SizedBox(
            width: 24,
            child: Text(
              '$count',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            onPressed: onIncrement,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}

class _PlanGroupCard extends StatelessWidget {
  const _PlanGroupCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.items,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final List<String> items;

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
                Icon(icon, color: accent, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 5),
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
                        item,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.35,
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
