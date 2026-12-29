import 'package:material_ui/material_ui.dart';

// "or" line ra "Continue with Google" button (login ra signup ma)
// Ahile button matra cha, asli Google sign-in pachi jodne
class MyGoogleButtonWidget extends StatelessWidget {
  const MyGoogleButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          children: [
            Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text("or"),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Google sign-in coming soon")),
            ),
            icon: const Icon(Icons.mail_outline),
            label: const Text("Continue with Google"),
          ),
        ),
      ],
    );
  }
}
