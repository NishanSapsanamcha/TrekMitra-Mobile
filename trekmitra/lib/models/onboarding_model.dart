// Onboarding ko euta page ko data
class OnboardingModel {
  final String title;
  final String subtitle;

  const OnboardingModel({required this.title, required this.subtitle});
}

// 3 ota onboarding page
const List<OnboardingModel> onboardingList = [
  OnboardingModel(
    title: "Discover Treks",
    subtitle: "Find routes across the regions of Nepal in one place",
  ),
  OnboardingModel(
    title: "Plan Your Trek",
    subtitle: "Check difficulty, duration, altitude and the best season",
  ),
  OnboardingModel(
    title: "Save Your Favourites",
    subtitle: "Keep the treks you want to do and compare them",
  ),
];
