import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/screens/admin_dashboard_screen.dart';
import 'package:rainwater_calculator/screens/alerts_screen.dart';
import 'package:rainwater_calculator/screens/cyclone_safety_screen.dart';
import 'package:rainwater_calculator/screens/dashboard_screen.dart';
import 'package:rainwater_calculator/screens/disaster_awareness_screen.dart';
import 'package:rainwater_calculator/screens/documents_screen.dart';
import 'package:rainwater_calculator/screens/earthquake_safety_screen.dart';
import 'package:rainwater_calculator/screens/emergency_bag_screen.dart';
import 'package:rainwater_calculator/screens/emergency_contacts_screen.dart';
import 'package:rainwater_calculator/screens/evacuation_guide_screen.dart';
import 'package:rainwater_calculator/screens/family_planner_screen.dart';
import 'package:rainwater_calculator/screens/fire_safety_screen.dart';
import 'package:rainwater_calculator/screens/flood_safety_screen.dart';
import 'package:rainwater_calculator/screens/guide_screen.dart';
import 'package:rainwater_calculator/screens/login_screen.dart';
import 'package:rainwater_calculator/screens/quiz_screen.dart';
import 'package:rainwater_calculator/screens/register_screen.dart';
import 'package:rainwater_calculator/screens/shelters_screen.dart';

void main() {
  testWidgets('Disaster Management homepage renders welcome, navigation, and preparedness info', (tester) async {
    await tester.pumpWidget(const DisasterManagementApp());

    expect(find.text('SafeGuard'), findsOneWidget);
    expect(find.text('Welcome to SafeGuard'), findsOneWidget);
    expect(find.text('Nearby Emergency Notifications'), findsOneWidget);
    expect(find.text('Quick Navigation'), findsOneWidget);
    expect(find.text('Emergency Preparedness'), findsOneWidget);
    expect(find.text('Hazard Action Cards'), findsOneWidget);

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Shelters'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('DashboardScreen displays readiness progress, checklist, and quick access', (tester) async {
    await tester.pumpWidget(MaterialApp(home: DashboardScreen(onNavigate: (_) {})));

    expect(find.text('Preparedness Dashboard'), findsOneWidget);
    expect(find.text('Emergency Readiness'), findsOneWidget);
    expect(find.text('Quick Access'), findsOneWidget);
    expect(find.text('Checklist Progress'), findsOneWidget);
    expect(find.text('Emergency Preparedness Info'), findsOneWidget);
    expect(find.text('Emergency Bag (3/6)'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
  });

  testWidgets('EmergencyBagScreen displays essential items and tracks packing progress', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EmergencyBagScreen()));

    expect(find.text('Emergency Bag Checklist'), findsOneWidget);
    expect(find.text('Drinking Water'), findsOneWidget);
    expect(find.text('Non-Perishable Food'), findsOneWidget);
    expect(find.text('Extra Clothes & Rain Gear'), findsOneWidget);
    expect(find.text('Medicines & First Aid Kit'), findsOneWidget);
    expect(find.text('Flashlight & Spare Batteries'), findsOneWidget);
    expect(find.text('3 of 8 essential items packed and ready.'), findsOneWidget);
  });

  testWidgets('GuideScreen displays food, water, and first aid kit sections', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GuideScreen()));

    expect(find.text('Food & Drinking Water'), findsOneWidget);
    expect(find.text('Drinking Water Essentials'), findsOneWidget);
    expect(find.text('Emergency Food Supplies'), findsOneWidget);
    expect(find.text('Storage & Safety Tips'), findsOneWidget);
    expect(find.text('First Aid Kit'), findsOneWidget);
    expect(find.text('Wound Care & Bandages'), findsOneWidget);
    expect(find.text('Essential Medicines'), findsOneWidget);
    expect(find.text('Tools & Protection'), findsOneWidget);
    expect(find.text('Maintaining Your Medical Kit'), findsOneWidget);
    expect(find.text('Clothing & Personal Hygiene'), findsOneWidget);
    expect(find.text('Extra Clothes & Blankets'), findsOneWidget);
    expect(find.text('Personal Hygiene & Sanitation'), findsOneWidget);
    expect(find.text('Open Emergency Bag Checklist'), findsOneWidget);
    expect(find.text('Open Important Documents Checklist'), findsOneWidget);
  });

  testWidgets('ImportantDocumentsScreen displays identity, insurance, and medical record checklists', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ImportantDocumentsScreen()));

    expect(find.text('Important Documents'), findsOneWidget);
    expect(find.text('Document Readiness'), findsOneWidget);
    expect(find.text('Government Photo ID'), findsOneWidget);
    expect(find.text('Health Insurance Policy'), findsOneWidget);
    expect(find.text('Prescriptions & Allergy List'), findsOneWidget);
  });

  testWidgets('FamilyPlannerScreen calculates 3-day water and food supplies', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FamilyPlannerScreen()));

    expect(find.text('Family Bag Planner'), findsOneWidget);
    expect(find.text('3-Day Household Estimate'), findsOneWidget);
    expect(find.text('36L'), findsOneWidget);
    expect(find.text('27'), findsOneWidget);
    expect(find.text("Children's Needs (1)"), findsOneWidget);
  });

  testWidgets('FloodSafetyScreen displays causes, warning signs, and community dangers', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FloodSafetyScreen()));

    expect(find.text('Flood Safety Information'), findsOneWidget);
    expect(find.text('Common Causes of Floods'), findsOneWidget);
    expect(find.text('Early Warning Signs'), findsOneWidget);
    expect(find.text('Possible Dangers to Communities'), findsOneWidget);
    expect(find.text('Before a Flood'), findsOneWidget);
    expect(find.text('During a Flood'), findsOneWidget);
    expect(find.text('After a Flood'), findsOneWidget);
    expect(find.text("Turn Around, Don't Drown"), findsOneWidget);
  });

  testWidgets('EarthquakeSafetyScreen displays causes, effects, and precautions', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EarthquakeSafetyScreen()));

    expect(find.text('Earthquake Safety'), findsOneWidget);
    expect(find.text('Causes of Earthquakes'), findsOneWidget);
    expect(find.text('Effects of Earthquakes'), findsOneWidget);
    expect(find.text('Before an Earthquake'), findsOneWidget);
    expect(find.text('During an Earthquake'), findsOneWidget);
    expect(find.text('After an Earthquake'), findsOneWidget);
    expect(find.text('Drop, Cover & Hold On'), findsOneWidget);
  });

  testWidgets('CycloneSafetyScreen displays warnings, preparation, and risks', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CycloneSafetyScreen()));

    expect(find.text('Cyclone Safety'), findsOneWidget);
    expect(find.text('Cyclone Warnings & Signs'), findsOneWidget);
    expect(find.text('Preparation Methods'), findsOneWidget);
    expect(find.text('Possible Risks & Hazards'), findsOneWidget);
    expect(find.text('Before a Cyclone'), findsOneWidget);
    expect(find.text('During a Cyclone'), findsOneWidget);
    expect(find.text('After a Cyclone'), findsOneWidget);
    expect(find.text('Stay Indoors & Away from Windows'), findsOneWidget);
  });

  testWidgets('FireSafetyScreen displays fire prevention methods', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FireSafetyScreen()));

    expect(find.text('Fire Safety'), findsOneWidget);
    expect(find.text('Kitchen & Home Prevention'), findsOneWidget);
    expect(find.text('Electrical Fire Prevention'), findsOneWidget);
    expect(find.text('Detection & Preparedness'), findsOneWidget);
    expect(find.text('Emergency Actions During a Fire'), findsOneWidget);
    expect(find.text('Immediate Evacuation Steps'), findsOneWidget);
    expect(find.text('If Trapped or Clothes Catch Fire'), findsOneWidget);
    expect(find.text('Emergency Fire Helpline: 101'), findsOneWidget);
  });

  testWidgets('EvacuationGuideScreen displays safe evacuation steps', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EvacuationGuideScreen()));

    expect(find.text('Evacuation Guide'), findsOneWidget);
    expect(find.text('1. Prepare Before Leaving'), findsOneWidget);
    expect(find.text('2. Choose a Safe Route'), findsOneWidget);
    expect(find.text('3. Travel Safely & Check In'), findsOneWidget);
    expect(find.text('Evacuation Planning'), findsOneWidget);
    expect(find.text('Primary Safe Meeting Point'), findsOneWidget);
    expect(find.text('Emergency Travel Arrangement'), findsOneWidget);
    expect(find.text('Leave Early, Follow Official Routes'), findsOneWidget);
  });

  testWidgets('EmergencyContactsScreen displays family, hospital, and emergency service numbers', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EmergencyContactsScreen()));

    expect(find.text('Emergency Contacts'), findsOneWidget);
    expect(find.text('National Emergency'), findsOneWidget);
    expect(find.text('112'), findsOneWidget);
    expect(find.text('City General Hospital'), findsOneWidget);
    expect(find.text('Primary Family Contact'), findsOneWidget);
    expect(find.text('Add Contact'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsWidgets);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
  });

  testWidgets('DisasterAwarenessScreen displays natural disasters and community effects', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DisasterAwarenessScreen()));

    expect(find.text('Disaster Awareness'), findsOneWidget);
    expect(find.text('Floods'), findsOneWidget);
    expect(find.text('Earthquakes'), findsOneWidget);
    expect(find.text('Cyclones & Severe Storms'), findsOneWidget);
    expect(find.text('Wildfires & Urban Fires'), findsOneWidget);
    expect(find.text('Heatwaves'), findsOneWidget);
    expect(find.text('Landslides'), findsOneWidget);
    expect(find.text('Educational Safety Tips & Prevention'), findsOneWidget);
    expect(find.text('Stay Informed Early'), findsOneWidget);
    expect(find.text('Strengthen Your Home'), findsOneWidget);
    expect(find.text('Practice Your Family Plan'), findsOneWidget);
  });

  testWidgets('AlertsScreen displays nearby emergency warnings and announcements', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AlertsScreen()));

    expect(find.text('Nearby Emergency Alerts'), findsOneWidget);
    expect(find.text('Heavy Rainfall Advisory'), findsOneWidget);
    expect(find.text('High-Wind Watch'), findsOneWidget);
    expect(find.text('Community Cyclone Drill'), findsOneWidget);
    expect(find.text('Safe Drinking Water Notice'), findsOneWidget);
    expect(find.text('Notification Reminders'), findsOneWidget);
    expect(find.text('Emergency Bag Preparation'), findsOneWidget);
    expect(find.text('Safety Updates'), findsOneWidget);
    expect(find.text('Preparedness Activities'), findsOneWidget);
  });

  testWidgets('SheltersScreen displays interactive emergency facilities map', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SheltersScreen()));

    expect(find.text('Nearby Emergency Map'), findsOneWidget);
    expect(find.text('Nearby Emergency Facilities'), findsOneWidget);
    expect(find.text('Community Relief Center'), findsWidgets);
    expect(find.text('City General Hospital'), findsOneWidget);
    expect(find.text('Central Fire Station'), findsOneWidget);
    expect(find.text('North Zone Police Station'), findsOneWidget);
  });

  testWidgets('QuizScreen displays multiple choice question and updates score on answer', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuizScreen()));

    expect(find.text('Preparedness Quiz'), findsOneWidget);
    expect(find.text('Question 1 of 6'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);

    await tester.tap(find.text('Drop, Cover, and Hold On under a sturdy table'));
    await tester.pump();

    expect(find.text('Score: 1'), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);
  });

  testWidgets('AdminDashboardScreen displays management tabs and summary stats', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AdminDashboardScreen()));

    expect(find.text('Admin Dashboard'), findsOneWidget);
    expect(find.text('Disasters'), findsWidgets);
    expect(find.text('Guidelines'), findsWidgets);
    expect(find.text('Alerts'), findsWidgets);
    expect(find.text('Users'), findsWidgets);
    expect(find.text('Add Entry'), findsOneWidget);
  });

  testWidgets('RegisterScreen displays all 5 fields and validates mismatched passwords', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
    expect(find.text('Create Account'), findsNWidgets(2));

    await tester.enterText(find.widgetWithText(TextFormField, 'Full Name'), 'Asha Nair');
    await tester.enterText(find.widgetWithText(TextFormField, 'Email Address'), 'asha@example.com');
    await tester.enterText(find.widgetWithText(TextFormField, 'Phone Number'), '9876543210');
    await tester.enterText(find.widgetWithText(TextFormField, 'Password'), 'SafePass1');
    await tester.enterText(find.widgetWithText(TextFormField, 'Confirm Password'), 'Different1');

    await tester.tap(find.widgetWithText(FilledButton, 'Create Account'));
    await tester.pump();

    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('LoginScreen displays email and password fields and validates inputs', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign In'), findsNWidgets(2));
    expect(find.text('Create Account'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextFormField, 'Email Address'), 'invalid-email');
    await tester.enterText(find.widgetWithText(TextFormField, 'Password'), 'short');

    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pump();

    expect(find.text('Please enter a valid email address'), findsOneWidget);
    expect(find.text('Password must be at least 8 characters'), findsOneWidget);
  });
}
