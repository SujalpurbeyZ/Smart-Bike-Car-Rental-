import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class OnboardingIndicator extends StatelessWidget {
  final int currentIndex;

  const OnboardingIndicator({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          height: 6,
          width: currentIndex == index ? 20 : 6,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? AppColors.primary
                : AppColors.primarySoft,
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}
