import 'package:material_ui/material_ui.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Active Alerts')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: colors.surface,
            child: ListTile(
              leading: Icon(Icons.check_circle_outline, color: colors.primary),
              title: const Text(
                'No Severe Warnings in Your Area',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Stay prepared by keeping emergency notifications enabled and reviewing your 72-hour kit.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
