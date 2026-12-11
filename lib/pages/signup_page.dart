import 'package:material_ui/material_ui.dart';
import 'package:smart_bike_car_rental/widgets/app_logo_widgets.dart';
import 'package:smart_bike_car_rental/widgets/my_textformfield_widget.dart';
import '../models/user_model.dart';
import '../widgets/my_button_widget.dart';
import 'login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void signup() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
        ),
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
        ),
      );
      return;
    }

    final user = UserModel(
      fullName: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    debugPrint('New user: ${user.fullName}');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account details saved for this demo'),
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
              Color(0xFF31558D),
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
                const SizedBox(height: 25),

                const AppLogoWidget(),

                const SizedBox(height: 30),

                const Text(
                  'Create Account',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                MyTextFormFieldWidget(
                  hintText: 'Full Name',
                  controller: nameController,
                ),

                const SizedBox(height: 15),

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

                const SizedBox(height: 15),

                MyTextFormFieldWidget(
                  hintText: 'Confirm Password',
                  controller: confirmPasswordController,
                  isPassword: true,
                ),

                const SizedBox(height: 25),

                MyButtonWidget(
                  title: 'Sign Up',
                  onPressed: signup,
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'Already have an account? Login',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
