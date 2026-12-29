import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/pages/dashboard_page.dart';
import 'package:trekmitra/repositories/local_auth_repository.dart';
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
    _timer = Timer(const Duration(seconds: 2), openNextPage);
  }

  // "Remember me" garera login bhako: dashboard, natra onboarding
  Future<void> openNextPage() async {
    final user = await LocalAuthRepository().currentUser();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            user == null ? const OnboardingPage() : DashboardPage(user: user),
      ),
    );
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
