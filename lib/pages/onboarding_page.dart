
import 'package:material_ui/material_ui.dart';
import '../models/onboarding_model.dart';
import '../widgets/onboarding_indicator.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {

  final PageController pageController = PageController();

  int currentIndex = 0;

  final Color blueColor = const Color(0xFF405EB8);
  final Color redColor = const Color(0xFFAD3434);

  void nextPage() {
    if (currentIndex < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      openLoginPage();
    }
  }

  void previousPage() {
    if (currentIndex > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void openLoginPage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blueColor,
      body: SafeArea(
        child: PageView.builder(
          controller: pageController,
          itemCount: onboardingPages.length,

          onPageChanged: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          itemBuilder: (context, index) {
            return buildOnboardingScreen(index);
          },
        ),
      ),
    );
  }

  Widget buildOnboardingScreen(int index) {
    final page = onboardingPages[index];
    const images = [
      'assets/images/car_image.jpg',
      'assets/images/bike_image.jpg',
      'assets/images/scooter_page.jpg',
    ];

    return Column(
      children: [

        // Top section
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
          child: Row(
            children: [

              if (index == 0)
                const Icon(
                  Icons.directions_car_outlined,
                  color: Colors.white,
                )
              else
                IconButton(
                  onPressed: previousPage,
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white24,
                  ),
                ),

              const Spacer(),

              if (index == 0)
                const Text(
                  'Smart Rental',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              const Spacer(),

              if (index != 2)
                TextButton(
                  onPressed: openLoginPage,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: blueColor,
                  ),
                  child: const Text('Skip'),
                ),

              if (index == 2)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFB9E9C2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '✓ KYC & QR Ready',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 11,
                    ),
                  ),
                ),
            ],
          ),
        ),

        // Vehicle image
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        // Extra information
        if (index == 0)
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                vehicleChip('Cars', true),
                vehicleChip('Bikes', false),
                vehicleChip('Scooters', false),
              ],
            ),
          ),

        if (index == 1)
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFF101D30),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xFFAD3434),
                  child: Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sawari AI Match',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Best fit for Pokhara highway • 4 riders',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: Colors.white),
              ],
            ),
          ),

        if (index == 2)
          Padding(
            padding: const EdgeInsets.all(10),
            child: Wrap(
              spacing: 8,
              children: [
                vehicleChip('eSewa', false),
                vehicleChip('Khalti', false),
                vehicleChip('Fonepay QR', false),
                vehicleChip('Card', false),
              ],
            ),
          ),

        const SizedBox(height: 5),

        // Bottom white information card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(22),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                page.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF20212A),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                page.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 18),

              OnboardingIndicator(
                currentIndex: currentIndex,
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: redColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        index == 2 ? 'Get started' : 'Next',
                      ),
                      if (index != 2) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, size: 18),
                      ],
                    ],
                  ),
                ),
              ),

              if (index == 2) ...[
                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: OutlinedButton(
                    onPressed: openLoginPage,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: blueColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      'I already have an account',
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget vehicleChip(String text, bool selected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF101D30) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black,
          fontSize: 11,
        ),
      ),
    );
  }
}
