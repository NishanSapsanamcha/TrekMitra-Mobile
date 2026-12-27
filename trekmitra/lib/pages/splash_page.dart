import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/pages/onboarding_page.dart';
import 'package:trekmitra/widgets/my_header_widget.dart';

// Timer chalne vayera StatefulWidget
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // 3 second paxi onboarding ma jane
    _timer = Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: MyHeaderWidget(
          title: "TrekMitra",
          subtitle: "Your guide to treks in Nepal",
        ),
      ),
    );
  }
}
