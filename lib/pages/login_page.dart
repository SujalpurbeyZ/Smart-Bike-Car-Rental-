import 'package:material_ui/material_ui.dart';

import 'package:smart_bike_car_rental/widgets/my_textformfield_widget.dart';

import 'dashboard_page.dart';
import '../widgets/auth_page_layout.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthPageLayout(
      title: 'Welcome Back',
      subtitle: 'Log in to manage your rides.',
      formFields: Column(
        children: [
          MyTextFormFieldWidget(
            hintText: 'Email Address',
            controller: emailController,
          ),
          const SizedBox(height: 10),
          MyTextFormFieldWidget(
            hintText: 'Password',
            controller: passwordController,
            isPassword: true,
          ),
        ],
      ),
      submitLabel: 'Login',
      onSubmit: login,
      footerPrompt: "Don't have an account?",
      footerActionLabel: 'Sign Up',
      onFooterAction: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SignupPage()),
        );
      },
    );
  }
}
