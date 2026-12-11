import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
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

  testWidgets('Forget Password opens the password reset page', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    final forgotPasswordButton = find.text('Forget Password?');
    await tester.ensureVisible(forgotPasswordButton);
    await tester.tap(forgotPasswordButton);
    await tester.pumpAndSettle();

    expect(
      find.text('Enter your email to receive a reset link.'),
      findsOneWidget,
    );
  });
}
