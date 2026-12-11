
import 'package:material_ui/material_ui.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(
          Icons.directions_bike,
          size: 45,
          color: Colors.white,
        ),
        const SizedBox(height: 8),
        const Text(
          'Smart Bike and Car Rental',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
