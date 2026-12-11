import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';
import 'package:trekmitra/models/onboarding_model.dart';
import 'package:trekmitra/pages/login_page.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';
import 'package:trekmitra/widgets/my_feature_tile_widget.dart';
import 'package:trekmitra/widgets/my_mountain_widget.dart';

// Page change huda state change huncha
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // Controller
  final PageController _pageController = PageController();

  // Ahile kun page ma cha
  int currentIndex = 0;

  final _gap = SizedBox(height: 8);

  // Last page ho ki haina
  bool get isLastPage => currentIndex == onboardingList.length - 1;

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  // Next → Next → Get Started
  void nextPage() {
    if (isLastPage) {
      goToLogin();
      return;
    }
    _pageController.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            children: [
              // Onboarding pages
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: onboardingList.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = onboardingList[index];
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          // Mountain picture
                          MyMountainWidget(
                            badgeText: item.badgeText,
                            badgeIcon: item.badgeIcon,
                          ),
                          SizedBox(height: 12),

                          // Title (pahilo page ma logo sanga)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (index == 0) ...[
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: AppColors.darkGreen,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.explore,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 6),
                              ],
                              Flexible(
                                child: Text(
                                  item.title,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: -0.6,
                                    color: AppColors.textDark,
                                  ),
                                ),
                              ),
                            ],
                          ), // Row
                          SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textGrey,
                            ),
                          ),
                          SizedBox(height: 12),

                          // Feature rows
                          for (final feature in item.features) ...[
                            MyFeatureTileWidget(feature: feature),
                            _gap,
                          ],
                        ],
                      ), // Column
                    ); // SingleChildScrollView
                  },
                ), // PageView.builder
              ), // Expanded
              // Dots indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(onboardingList.length, (index) {
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: currentIndex == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? AppColors.primary
                          : AppColors.pill,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ); // AnimatedContainer
                }),
              ), // Row
              SizedBox(height: 16),

              // Next / Get Started button
              MyButtonWidget(
                text: isLastPage ? "Get Started" : "Next",
                showArrow: true,
                onPressed: nextPage,
              ),
              SizedBox(height: 6),

              // Sign in link
              TextButton(
                onPressed: goToLogin,
                child: Text(
                  "I already have an account • Sign In",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ), // Column
        ), // Padding
      ), // SafeArea
    ); // Scaffold
  }
}
