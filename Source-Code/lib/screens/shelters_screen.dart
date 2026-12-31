import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SheltersScreen extends StatefulWidget {
  const SheltersScreen({super.key});

  @override
  State<SheltersScreen> createState() => _SheltersScreenState();
}

class _SheltersScreenState extends State<SheltersScreen> {
  static const List<String> _filters = ['All', 'Shelters', 'Hospitals', 'Fire', 'Police'];
  String _selectedFilter = 'All';
  int _selectedFacilityIndex = 0;

  final List<_EmergencyFacility> _facilities = const [
    _EmergencyFacility(
      name: 'Community Relief Center',
      category: 'Shelters',
      distance: '1.2 km',
      address: '14 Civic Park Road',
      status: 'Open • 220 beds available',
      icon: Icons.location_city_outlined,
      accent: AppTheme.safeGreen,
      mapX: 0.30,
      mapY: 0.35,
    ),
    _EmergencyFacility(
      name: 'City General Hospital',
      category: 'Hospitals',
      distance: '1.8 km',
      address: '88 Medical Avenue',
      status: '24/7 Emergency & Trauma',
      icon: Icons.local_hospital_outlined,
      accent: Color(0xFF0277BD),
      mapX: 0.72,
      mapY: 0.28,
    ),
    _EmergencyFacility(
      name: 'Central Fire Station',
      category: 'Fire',
      distance: '2.4 km',
      address: '5 Station Lane',
      status: 'Active Dispatch Unit',
      icon: Icons.local_fire_department_outlined,
      accent: AppTheme.alertRed,
      mapX: 0.68,
      mapY: 0.70,
    ),
    _EmergencyFacility(
      name: 'North Zone Police Station',
      category: 'Police',
      distance: '2.9 km',
      address: '42 Main Boulevard',
      status: '24/7 Help Desk',
      icon: Icons.local_police_outlined,
      accent: Color(0xFF5E35B1),
      mapX: 0.24,
      mapY: 0.72,
    ),
  ];

  List<_EmergencyFacility> get _filteredFacilities {
    if (_selectedFilter == 'All') return _facilities;
    return _facilities.where((f) => f.category == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final visible = _filteredFacilities;
    final safeIndex = _selectedFacilityIndex.clamp(0, _facilities.length - 1);
    final selected = _facilities[safeIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Emergency Map')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            _buildInteractiveMap(context, colors, visible),
            const SizedBox(height: 14),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  return FilterChip(
                    label: Text(filter),
                    selected: filter == _selectedFilter,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Card(
              color: colors.primaryContainer.withValues(alpha: 0.65),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: selected.accent.withValues(alpha: 0.16),
                  child: Icon(selected.icon, color: selected.accent),
                ),
                title: Text(
                  selected.name,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: Text(
                  '${selected.address} • ${selected.distance}\n${selected.status}',
                ),
                isThreeLine: true,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Nearby Emergency Facilities',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            ...visible.map((facility) {
              final originalIndex = _facilities.indexOf(facility);
              final isSelected = originalIndex == safeIndex;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  color: isSelected
                      ? facility.accent.withValues(alpha: 0.08)
                      : colors.surface,
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    onTap: () => setState(() => _selectedFacilityIndex = originalIndex),
                    leading: CircleAvatar(
                      backgroundColor: facility.accent.withValues(alpha: 0.12),
                      child: Icon(facility.icon, color: facility.accent, size: 20),
                    ),
                    title: Text(
                      facility.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text('${facility.category} • ${facility.address}'),
                    trailing: Text(
                      facility.distance,
                      style: TextStyle(
                        color: facility.accent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildInteractiveMap(
    BuildContext context,
    ColorScheme colors,
    List<_EmergencyFacility> visible,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        height: 240,
        decoration: BoxDecoration(
          color: const Color(0xFFE3EEF0),
          border: Border.all(color: colors.outlineVariant),
          borderRadius: BorderRadius.circular(22),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;
            return Stack(
              children: [
                CustomPaint(
                  size: Size(width, height),
                  painter: _MapGridPainter(),
                ),
                // Current user location marker
                Positioned(
                  left: width * 0.50 - 12,
                  top: height * 0.50 - 12,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.22),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  ),
                ),
                // Facility pins
                ...visible.map((facility) {
                  final originalIndex = _facilities.indexOf(facility);
                  final isSelected = originalIndex == _selectedFacilityIndex;
                  return Positioned(
                    left: width * facility.mapX - 20,
                    top: height * facility.mapY - 20,
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedFacilityIndex = originalIndex),
                      child: AnimatedScale(
                        scale: isSelected ? 1.15 : 1.0,
                        duration: const Duration(milliseconds: 180),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: facility.accent,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.18),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(facility.icon, color: Colors.white, size: 20),
                        ),
                      ),
                    ),
                  );
                }),
                Positioned(
                  left: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.my_location, size: 14, color: AppTheme.seed),
                        SizedBox(width: 5),
                        Text(
                          'You are here • Tap a pin',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A2B2E),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final minorRoadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..strokeWidth = 2.5;

    // Subtle street grid
    for (var i = 1; i < 6; i++) {
      final y = size.height * (i / 6);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), minorRoadPaint);
    }
    for (var i = 1; i < 6; i++) {
      final x = size.width * (i / 6);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), minorRoadPaint);
    }

    // Major roads
    canvas.drawLine(Offset(0, size.height * 0.52), Offset(size.width, size.height * 0.48), roadPaint);
    canvas.drawLine(Offset(size.width * 0.48, 0), Offset(size.width * 0.52, size.height), roadPaint);
    canvas.drawLine(Offset(size.width * 0.15, 0), Offset(size.width * 0.85, size.height), minorRoadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EmergencyFacility {
  const _EmergencyFacility({
    required this.name,
    required this.category,
    required this.distance,
    required this.address,
    required this.status,
    required this.icon,
    required this.accent,
    required this.mapX,
    required this.mapY,
  });

  final String name;
  final String category;
  final String distance;
  final String address;
  final String status;
  final IconData icon;
  final Color accent;
  final double mapX;
  final double mapY;
}
