import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

// Feature row ko data (icon + title + subtitle)
class FeatureModel {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;

  FeatureModel({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor = AppColors.darkGreen,
  });
}

// Onboarding ko euta page ko data
class OnboardingModel {
  final String title;
  final String subtitle;
  final String badgeText; // mountain picture ko tala dekhine badge
  final IconData badgeIcon;
  final List<FeatureModel> features;

  OnboardingModel({
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.badgeIcon,
    required this.features,
  });
}

// 3 ota onboarding page
final List<OnboardingModel> onboardingList = [
  OnboardingModel(
    title: "TrekMitra",
    subtitle: "Your guide to treks in Nepal",
    badgeText: "Thorong La 5,416m",
    badgeIcon: Icons.landscape,
    features: [
      FeatureModel(
        icon: Icons.explore,
        title: "Discover Treks",
        subtitle: "Find routes across the regions of Nepal",
      ),
      FeatureModel(
        icon: Icons.info_outline,
        title: "All Details in One Place",
        subtitle: "Difficulty, duration, altitude and season",
      ),
      FeatureModel(
        icon: Icons.map,
        title: "View Routes",
        subtitle: "See where each trek goes on a map",
      ),
    ],
  ),
  OnboardingModel(
    title: "Plan Your Trek",
    subtitle: "Know what to expect before you go",
    badgeText: "Namche 3,440m",
    badgeIcon: Icons.trending_up,
    features: [
      FeatureModel(
        icon: Icons.calendar_month,
        title: "Daily Itinerary",
        subtitle: "Check each day of the trek and its altitude",
      ),
      FeatureModel(
        icon: Icons.assignment,
        title: "Permits and Costs",
        subtitle: "See what you need and what it may cost",
      ),
      FeatureModel(
        icon: Icons.hotel,
        title: "Places to Stay",
        subtitle: "Find teahouses and lodges along the route",
      ),
    ],
  ),
  OnboardingModel(
    title: "Make It Yours",
    subtitle: "Keep track of the treks you like",
    badgeText: "Ready to explore",
    badgeIcon: Icons.hiking,
    features: [
      FeatureModel(
        icon: Icons.favorite_border,
        title: "Save Favourites",
        subtitle: "Keep the treks you want to do",
      ),
      FeatureModel(
        icon: Icons.reviews,
        title: "Read Reviews",
        subtitle: "Learn from other trekkers",
      ),
      FeatureModel(
        icon: Icons.filter_list,
        title: "Compare and Filter",
        subtitle: "Choose the trek that suits you",
      ),
    ],
  ),
];
