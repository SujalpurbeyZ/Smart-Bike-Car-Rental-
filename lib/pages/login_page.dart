
import 'package:material_ui/material_ui.dart';
import 'package:smart_bike_car_rental/widgets/app_logo_widgets.dart';
import 'package:smart_bike_car_rental/widgets/my_textformfield_widget.dart';
import '../widgets/my_button_widget.dart';
import 'signup_page.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter email and password'),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(),
      ),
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
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF68A2E8),
              Color(0xFF536BC0),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                const SizedBox(height: 35),

                const AppLogoWidget(),

                const SizedBox(height: 35),

                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Log in to manage your rides.',
                  style: TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 35),

                MyTextFormFieldWidget(
                  hintText: 'Email Address',
                  controller: emailController,
                ),

                const SizedBox(height: 15),

                MyTextFormFieldWidget(
                  hintText: 'Password',
                  controller: passwordController,
                  isPassword: true,
                ),

                Align(
                  alignment: Alignment.centerRight,
                 
                ),

                const SizedBox(height: 15),

                MyButtonWidget(
                  title: 'Login',
                  onPressed: login,
                ),

                const SizedBox(height: 20),

                const Text(
                  'OR',
                  style: TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 20),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(color: Colors.white),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      },
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
