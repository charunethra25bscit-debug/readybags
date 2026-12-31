import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Disaster Management homepage renders welcome, navigation, and preparedness info', (tester) async {
    await tester.pumpWidget(const DisasterManagementApp());

    expect(find.text('SafeGuard'), findsOneWidget);
    expect(find.text('Welcome to SafeGuard'), findsOneWidget);
    expect(find.text('Quick Navigation'), findsOneWidget);
    expect(find.text('Emergency Preparedness'), findsOneWidget);
    expect(find.text('Hazard Action Cards'), findsOneWidget);

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Shelters'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
