import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_bike_car_rental/app.dart';
import 'package:smart_bike_car_rental/pages/dashboard_page.dart';
import 'package:smart_bike_car_rental/pages/login_page.dart';

void main() {
  testWidgets('Sign Up opens the account creation page', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    final signUpButton = find.text('Sign Up');
    await tester.ensureVisible(signUpButton);
    await tester.tap(signUpButton);
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('Dashboard renders its main sections', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Where to next?'), findsOneWidget);
    expect(find.text('Popular near you'), findsOneWidget);
  });

  testWidgets('App navigation opens dashboard without localization errors', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'test@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'password');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Where to next?'), findsOneWidget);
    expect(find.text('Popular near you'), findsOneWidget);
  });
}
