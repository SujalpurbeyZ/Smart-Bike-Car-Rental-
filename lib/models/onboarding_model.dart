class OnboardingModel {
  final String title;
  final String description;

  OnboardingModel({
    required this.title,
    required this.description,
  });
}

List<OnboardingModel> onboardingPages = [
  OnboardingModel(
    title: 'Cars, bikes & scooters ready when you are',
    description:
        'Browse verified rides from Hyundai Creta to Royal Enfield Himalayan with transparent daily NPR rates and zero hidden fees.',
  ),
  OnboardingModel(
    title: 'Not sure what to rent? Ask Sawari AI',
    description:
        'Share your destination, group size, and budget. Sawari AI recommends the ideal car or bike in seconds.',
  ),
  OnboardingModel(
    title: 'Pay locally & pick up at nearby hubs',
    description:
        'Book in minutes and collect your keys at Thamel, Lazimpat, Baneshwor, or Tribhuvan International Airport.',
  ),
];
