import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/pages/dashboard_page.dart';
import 'package:trekmitra/pages/signup_page.dart';
import 'package:trekmitra/view_models/login_view_model.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';
import 'package:trekmitra/widgets/my_pill_widget.dart';
import 'package:trekmitra/widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Key
  final _globalKey = GlobalKey<FormState>();

  final viewModel = LoginViewModel();

  final _gap = SizedBox(height: 16);

  @override
  void initState() {
    super.initState();
    // Email type garda green tick update garna
    emailController.addListener(() => setState(() {}));
  }

  // Email sahi cha bhane green tick dekhaune
  bool get isEmailValid =>
      UserModel.validateEmail(emailController.text) == null;

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // Sign in button thichda
  Future<void> login() async {
    if (viewModel.isLoading) return;
    if (!_globalKey.currentState!.validate()) return;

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
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  // Signup page ma jane, pharkida user data aaucha
  Future<void> goToSignup() async {
    final String? email = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const SignupPage()),
    );
    if (email == null || !mounted) return;

    // Signup gareko email auto fill garne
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
        child: Form(
          key: _globalKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Mountain logo box
                Center(
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.landscape,
                      size: 32,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Welcome back",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  "Sign in to explore treks in Nepal",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: AppColors.textGrey),
                ),
                SizedBox(height: 48),

                // Email
                MyTextFormFieldWidget(
                  controller: emailController,
                  labelText: "EMAIL ADDRESS",
                  hintText: "sherpa@basecamp.org",
                  prefixIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  fillColor: AppColors.card,
                  validator: UserModel.validateEmail,
                  suffixIcon: isEmailValid
                      ? Icon(
                          Icons.check_circle_outline,
                          size: 18,
                          color: AppColors.primary,
                        )
                      : null,
                ),
                _gap,

                // Password (login ma khali cha ki matra check)
                MyTextFormFieldWidget(
                  controller: passwordController,
                  labelText: "PASSWORD",
                  hintText: "Enter your password",
                  prefixIcon: Icons.lock_outline,
                  isObscure: true,
                  fillColor: AppColors.card,
                  validator: (value) =>
                      UserModel.validateRequired(value, "password"),
                ),
                SizedBox(height: 8),

                // Remember me + Forgot password
                Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: ListenableBuilder(
                        listenable: viewModel,
                        builder: (context, _) => Checkbox(
                          value: viewModel.rememberMe,
                          activeColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(3),
                          ),
                          onChanged: (value) =>
                              viewModel.setRememberMe(value ?? false),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Remember me",
                      style: TextStyle(fontSize: 14, color: AppColors.textDark),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () => showMessage("Coming soon"),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                      ),
                      child: Text("Forgot password?"),
                    ),
                  ],
                ), // Row
                SizedBox(height: 8),

                // Sign in button
                MyButtonWidget(
                  text: "Sign In",
                  showArrow: true,
                  onPressed: login,
                ),
                SizedBox(height: 12),

                Center(
                  child: MyPillWidget(
                    icon: Icons.check_circle_outline,
                    text: "Trek information in one place",
                  ),
                ),
                SizedBox(height: 48),

                // Create account link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 14, color: AppColors.textGrey),
                    ),
                    TextButton(
                      onPressed: goToSignup,
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                      ),
                      child: Text("Create account"),
                    ),
                  ],
                ), // Row

                Center(
                  child: MyPillWidget(
                    icon: Icons.security,
                    text: "Your account is saved on this device",
                    backgroundColor: AppColors.card,
                    textColor: AppColors.textLight,
                  ),
                ),
              ],
            ), // Column
          ), // SingleChildScrollView
        ), // Form
      ), // SafeArea
    ); // Scaffold
  }
}
