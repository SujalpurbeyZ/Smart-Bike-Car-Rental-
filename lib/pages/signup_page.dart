import 'package:material_ui/material_ui.dart';

import 'package:smart_bike_car_rental/widgets/my_textformfield_widget.dart';

import '../models/user_model.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_page_layout.dart';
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
  String? selectedGender;

  void signup() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty ||
        selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all fields and select a gender'),
        ),
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    final user = UserModel(
      fullName: nameController.text,
      gender: selectedGender!,
      email: emailController.text,
      password: passwordController.text,
    );

    debugPrint('New user: ${user.fullName}');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Account details saved for this demo')),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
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
    return AuthPageLayout(
      title: 'Create Account',
      subtitle: 'Sign up to get started with your next ride.',
      formFields: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MyTextFormFieldWidget(
            hintText: 'Full Name',
            controller: nameController,
          ),

          const SizedBox(height: 10),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Gender',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'Male',
                  label: Text('Male'),
                  icon: Icon(Icons.male),
                ),
                ButtonSegment(
                  value: 'Female',
                  label: Text('Female'),
                  icon: Icon(Icons.female),
                ),
              ],
              selected: selectedGender == null ? const {} : {selectedGender!},
              emptySelectionAllowed: true,
              showSelectedIcon: false,
              onSelectionChanged: (selection) {
                setState(() {
                  selectedGender = selection.isEmpty ? null : selection.first;
                });
              },
              style: ButtonStyle(
                foregroundColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.selected)
                      ? AppColors.primaryDark
                      : Colors.white,
                ),
                backgroundColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.selected)
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.12),
                ),
                side: WidgetStatePropertyAll(
                  BorderSide(color: Colors.white.withValues(alpha: 0.7)),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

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

          const SizedBox(height: 10),

          MyTextFormFieldWidget(
            hintText: 'Confirm Password',
            controller: confirmPasswordController,
            isPassword: true,
          ),
        ],
      ),
      submitLabel: 'Sign Up',
      onSubmit: signup,
      footerPrompt: 'Already have an account?',
      footerActionLabel: 'Login',
      onFooterAction: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      },
    );
  }
}
