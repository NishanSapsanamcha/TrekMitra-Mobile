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
    subtitle: "Your offline trekking safety companion",
    badgeText: "5,416m Pass Ready",
    badgeIcon: Icons.landscape,
    features: [
      FeatureModel(
        icon: Icons.wifi_off,
        title: "Works 100% Offline",
        subtitle: "Full maps & trail guidance without signal",
      ),
      FeatureModel(
        icon: Icons.download_for_offline,
        title: "Download Before You Go",
        subtitle: "Save routes and trek notes on your phone",
      ),
      FeatureModel(
        icon: Icons.battery_saver,
        title: "Battery Friendly",
        subtitle: "Light on power for long days on the trail",
      ),
    ],
  ),
  OnboardingModel(
    title: "Track Your Altitude",
    subtitle: "Climb high safely and acclimatize well",
    badgeText: "3,440m Namche",
    badgeIcon: Icons.trending_up,
    features: [
      FeatureModel(
        icon: Icons.monitor_heart,
        title: "AMS Risk Tracking",
        subtitle: "Ascent tracking & altitude sickness alerts",
      ),
      FeatureModel(
        icon: Icons.bedtime,
        title: "Acclimatization Reminders",
        subtitle: "Know when to rest before going higher",
      ),
      FeatureModel(
        icon: Icons.show_chart,
        title: "Daily Ascent Log",
        subtitle: "See how much you climbed each day",
      ),
    ],
  ),
  OnboardingModel(
    title: "Help When You Need It",
    subtitle: "Emergency tools that work without internet",
    badgeText: "SOS Ready",
    badgeIcon: Icons.sos,
    features: [
      FeatureModel(
        icon: Icons.emergency_share,
        title: "Emergency SOS Beacon",
        subtitle: "Send your location & SMS alert in one tap",
        iconColor: AppColors.danger,
      ),
      FeatureModel(
        icon: Icons.share_location,
        title: "Share Your Route",
        subtitle: "Let family follow your trek plan",
      ),
      FeatureModel(
        icon: Icons.contacts,
        title: "Trusted Contacts",
        subtitle: "Save guides and family for quick calls",
      ),
    ],
  ),
];
