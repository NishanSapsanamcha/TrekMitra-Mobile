import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/widgets/my_auth_layout_widget.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';
import 'package:trekmitra/widgets/my_textformfield_widget.dart';

// Forgot password: ahile UI matra, email pathaune kaam backend le garcha
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key, this.email = ""});

  final String email; // login ma lekheko email

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  late final emailController = TextEditingController(text: widget.email);
  final _formKey = GlobalKey<FormState>();
  bool isSent = false;

  void sendLink() {
    if (!_formKey.currentState!.validate()) return;
    // TODO: backend banepachi yaha API call garne
    setState(() => isSent = true);
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MyAuthLayoutWidget(
      image: "assets/images/onboarding_save.jpg",
      title: isSent ? "Check your email" : "Forgot password?",
      subtitle: isSent
          ? "A reset link would go to ${emailController.text.trim()}"
          : "Enter your email and we'll send you a reset link",
      child: isSent ? _buildSent() : _buildForm(),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          MyTextFormFieldWidget(
            controller: emailController,
            labelText: "Email",
            prefixIcon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            validator: UserModel.validateEmail,
          ),
          const SizedBox(height: 24),
          MyButtonWidget(text: "Send Reset Link", onPressed: sendLink),
        ],
      ),
    );
  }

  Widget _buildSent() {
    return Column(
      children: [
        const Text("Demo only: no email is sent yet."),
        const SizedBox(height: 24),
        MyButtonWidget(
          text: "Back to Sign In",
          onPressed: () => Navigator.pop(context),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => isSent = false),
          child: const Text("Use a different email"),
        ),
      ],
    );
  }
}
