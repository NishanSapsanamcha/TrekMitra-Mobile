import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';
import 'package:trekmitra/models/onboarding_model.dart';
import 'package:trekmitra/pages/login_page.dart';
import 'package:trekmitra/view_models/onboarding_view_model.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  final viewModel = OnboardingViewModel();

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  // Next → Next → Get Started
  void nextPage() {
    if (viewModel.isLastPage) {
      goToLogin();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Photo mathi status bar ko icon seto dekhiyos
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: [
            // Full screen photo
            PageView.builder(
              controller: _pageController,
              itemCount: viewModel.pages.length,
              onPageChanged: viewModel.setPage,
              itemBuilder: (context, index) =>
                  _OnboardingSlide(item: viewModel.pages[index]),
            ),
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: FilledButton.tonal(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(64, 40),
                    ),
                    onPressed: goToLogin,
                    child: const Text("Skip"),
                  ),
                ),
              ),
            ),
            // Page change huda dots ra button matra rebuild huncha
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: ListenableBuilder(
                    listenable: viewModel,
                    builder: (context, _) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var i = 0; i < viewModel.pages.length; i++)
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                height: 8,
                                width: viewModel.currentIndex == i ? 24 : 8,
                                decoration: BoxDecoration(
                                  color: viewModel.currentIndex == i
                                      ? theme.colorScheme.primary
                                      : Colors.white38,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        MyButtonWidget(
                          text: viewModel.isLastPage ? "Get Started" : "Next",
                          onPressed: nextPage,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Euta page: photo, tala gadha shade, ani text
class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.item});

  final OnboardingModel item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(item.image, fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.35, 0.72, 1],
              colors: [
                Colors.transparent,
                Color(0xCC0E130F),
                AppColors.background,
              ],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            // tala ko dots ra button ko lagi thau chodne
            padding: const EdgeInsets.fromLTRB(24, 72, 24, 136),
            child: Align(
              alignment: Alignment.bottomLeft,
              // sano screen ma text scroll huncha
              child: SingleChildScrollView(
                reverse: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.subtitle,
                      style: textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
