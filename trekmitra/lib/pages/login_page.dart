import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/pages/dashboard_page.dart';
import 'package:trekmitra/pages/signup_page.dart';
import 'package:trekmitra/view_models/login_view_model.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';
import 'package:trekmitra/widgets/my_header_widget.dart';
import 'package:trekmitra/widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final viewModel = LoginViewModel();
  final _formKey = GlobalKey<FormState>();

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // Sign in button thichda
  Future<void> login() async {
    if (viewModel.isLoading) return;
    if (!_formKey.currentState!.validate()) return;

    final user = await viewModel.login(
      emailController.text,
      passwordController.text,
    );
    if (!mounted) return;
    if (user == null) {
      showMessage("Wrong email or password");
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => DashboardPage(user: user)),
    );
  }

  // Signup page ma jane, pharkida email aaucha
  Future<void> goToSignup() async {
    final String? email = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const SignupPage()),
    );
    if (email == null || !mounted) return;

    emailController.text = email;
    showMessage("Account created. Please sign in.");
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const MyHeaderWidget(
                    title: "Welcome back",
                    subtitle: "Sign in to explore treks in Nepal",
                  ),
                  const SizedBox(height: 32),
                  MyTextFormFieldWidget(
                    controller: emailController,
                    labelText: "Email",
                    prefixIcon: Icons.mail_outline,
                    keyboardType: TextInputType.emailAddress,
                    validator: UserModel.validateEmail,
                  ),
                  const SizedBox(height: 16),
                  MyTextFormFieldWidget(
                    controller: passwordController,
                    labelText: "Password",
                    prefixIcon: Icons.lock_outline,
                    isObscure: true,
                    validator: (value) =>
                        UserModel.validateRequired(value, "password"),
                  ),
                  ListenableBuilder(
                    listenable: viewModel,
                    builder: (context, _) => Column(
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: viewModel.rememberMe,
                              onChanged: (value) =>
                                  viewModel.setRememberMe(value ?? false),
                            ),
                            const Text("Remember me"),
                            const Spacer(),
                            TextButton(
                              onPressed: () => showMessage("Coming soon"),
                              child: const Text("Forgot password?"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        MyButtonWidget(
                          text: "Sign In",
                          onPressed: viewModel.isLoading ? null : login,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: goToSignup,
                    child: const Text("Don't have an account? Create one"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
