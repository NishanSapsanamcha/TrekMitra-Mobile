// Onboarding ko euta page ko data
class OnboardingModel {
  final String title;
  final String subtitle;
  final String image; // asset ko path

  const OnboardingModel({
    required this.title,
    required this.subtitle,
    required this.image,
  });
}

// 3 ota onboarding page
const List<OnboardingModel> onboardingList = [
  OnboardingModel(
    title: "Discover Treks",
    image: "assets/images/onboarding_discover.jpg",
    subtitle: "Find routes across the regions of Nepal in one place",
  ),
  OnboardingModel(
    title: "Plan Your Trek",
    image: "assets/images/onboarding_plan.jpg",
    subtitle: "Check difficulty, duration, altitude and the best season",
  ),
  OnboardingModel(
    title: "Save Your Favourites",
    image: "assets/images/onboarding_save.jpg",
    subtitle: "Keep the treks you want to do and compare them",
  ),
];
