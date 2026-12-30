import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class MyButtonWidget extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const MyButtonWidget({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.authAction,
          foregroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(title),
      ),
    );
  }
}
