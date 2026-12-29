import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/photo_credits.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/pages/login_page.dart';
import 'package:trekmitra/repositories/local_auth_repository.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';
import 'package:trekmitra/widgets/my_header_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.user});

  final UserModel user;

  Future<void> logout(BuildContext context) async {
    await LocalAuthRepository().logout();
    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        MyHeaderWidget(title: user.fullName, subtitle: user.email),
        const SizedBox(height: 32),
        MyButtonWidget(text: "Log Out", onPressed: () => logout(context)),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => showDialog(
            context: context,
            builder: (context) => const AlertDialog(
              title: Text("Photo credits"),
              content: SingleChildScrollView(child: Text(photoCredits)),
            ),
          ),
          child: const Text("Photo credits"),
        ),
      ],
    );
  }
}
