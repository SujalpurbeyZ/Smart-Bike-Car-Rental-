import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_bike_car_rental/app.dart';
import 'package:smart_bike_car_rental/pages/dashboard_page.dart';
import 'package:smart_bike_car_rental/pages/login_page.dart';
import 'package:smart_bike_car_rental/pages/signup_page.dart';

void main() {
  testWidgets('Sign Up opens the account creation page', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    final signUpButton = find.text('Sign Up');
    await tester.ensureVisible(signUpButton);
    await tester.tap(signUpButton);
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('Sign Up lets the user choose Male or Female', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignupPage()));

    expect(find.text('Male'), findsOneWidget);
    expect(find.text('Female'), findsOneWidget);

    await tester.tap(find.text('Female'));
    await tester.pumpAndSettle();

    final genderSelector = tester.widget<SegmentedButton<String>>(
      find.byType(SegmentedButton<String>),
    );
    expect(genderSelector.selected, {'Female'});
  });

  testWidgets('Dashboard renders its main sections', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Where to next?'), findsOneWidget);
    expect(find.text('Popular near you'), findsOneWidget);
  });

  testWidgets('Dashboard bottom navigation opens every tab', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Available vehicles'), findsOneWidget);
    expect(find.text('Hyundai Creta'), findsOneWidget);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('Recent trips'), findsOneWidget);

    await tester.tap(find.text('Chat'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Savari Chat'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Personal information'), findsOneWidget);
  });

  testWidgets('App applies the bundled Open Sans font family', (tester) async {
    await tester.pumpWidget(const MyApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.textTheme.bodyMedium?.fontFamily, 'OpenSans');
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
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
