import 'package:material_ui/material_ui.dart';

class SheltersScreen extends StatelessWidget {
  const SheltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Safe Shelters')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: colors.surface,
            child: const ListTile(
              leading: Icon(Icons.location_city_outlined),
              title: Text(
                'Community Relief Center',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text('Designated evacuation & emergency supply hub'),
            ),
          ),
        ],
      ),
    );
  }
}
