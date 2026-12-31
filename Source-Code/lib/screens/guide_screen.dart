import 'package:material_ui/material_ui.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Preparedness Guide')),
      body: ListView(
        padding: const EdgeInsets.all(20),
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
        ],
      ),
    );
  }
}
