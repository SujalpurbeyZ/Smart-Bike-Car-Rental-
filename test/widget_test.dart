import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_bike_car_rental/app.dart';
import 'package:smart_bike_car_rental/pages/dashboard_page.dart';
import 'package:smart_bike_car_rental/pages/login_page.dart';
import 'package:smart_bike_car_rental/pages/signup_page.dart';
import 'package:smart_bike_car_rental/pages/splash_screen_page.dart';
import 'package:smart_bike_car_rental/theme/app_colors.dart';

void main() {
  testWidgets('Sign Up opens the account creation page', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    final signUpButton = find.text('Sign Up');
    await tester.ensureVisible(signUpButton);
    await tester.tap(signUpButton);
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('Splash screen fits a compact phone and animates its branding', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(home: SplashScreenPage()));
    await tester.pump(const Duration(milliseconds: 900));

    expect(find.text('SAWARI'), findsOneWidget);
    expect(find.text('Your journey, your way.'), findsOneWidget);
    expect(tester.takeException(), isNull);

    final brandingRect = tester.getRect(find.text('SAWARI'));
    expect(brandingRect.top, greaterThanOrEqualTo(0));
    expect(brandingRect.bottom, lessThan(568));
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

  testWidgets('Login and Sign Up share responsive mobile layout', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.pumpAndSettle();

    final loginField = tester.getRect(find.byType(TextFormField).first);
    final loginButton = tester.getRect(find.byType(ElevatedButton).first);
    expect(
      tester
          .widget<ElevatedButton>(find.byType(ElevatedButton).first)
          .style
          ?.backgroundColor
          ?.resolve({}),
      AppColors.authAction,
    );
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const MaterialApp(home: SignupPage()));
    await tester.pumpAndSettle();

    final signupField = tester.getRect(find.byType(TextFormField).first);
    final signupButton = tester.getRect(find.byType(ElevatedButton).first);
    expect(
      tester
          .widget<ElevatedButton>(find.byType(ElevatedButton).first)
          .style
          ?.backgroundColor
          ?.resolve({}),
      AppColors.authAction,
    );
    expect(signupField, loginField);
    expect(signupButton, loginButton);
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpWidget(const MaterialApp(home: SignupPage()));
    await tester.pumpAndSettle();

    final submitButton = find.widgetWithText(ElevatedButton, 'Sign Up');
    await tester.ensureVisible(submitButton);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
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

    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(
      tester.state<NavigatorState>(find.byType(Navigator)).canPop(),
      isFalse,
    );
  });

  testWidgets('App applies its font and consistent primary color theme', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    final theme = app.theme!;
    expect(theme.textTheme.bodyMedium?.fontFamily, 'OpenSans');
    expect(theme.colorScheme.primary, AppColors.primary);
    expect(
      theme.elevatedButtonTheme.style?.backgroundColor?.resolve({}),
      AppColors.primary,
    );
    expect(theme.inputDecorationTheme.fillColor, AppColors.surface);
    expect(theme.navigationBarTheme.indicatorColor, AppColors.primarySoft);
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
