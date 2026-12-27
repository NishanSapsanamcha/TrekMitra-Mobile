import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/view_models/signup_view_model.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';
import 'package:trekmitra/widgets/my_dropdown_widget.dart';
import 'package:trekmitra/widgets/my_pill_widget.dart';
import 'package:trekmitra/widgets/my_textformfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Controller
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController answerController = TextEditingController();

  final viewModel = SignupViewModel();

  // Key
  final _globalKey = GlobalKey<FormState>();

  final _gap = SizedBox(height: 8);

  // Register button thichda
  Future<void> signup() async {
    if (!_globalKey.currentState!.validate()) return;

    await viewModel.signUp(
      fullName: fullNameController.text,
      email: emailController.text,
      password: passwordController.text,
      securityAnswer: answerController.text,
    );
    if (!mounted) return;

    // Login page ma email pathaune
    Navigator.pop(context, emailController.text.trim().toLowerCase());
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    answerController.dispose();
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
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Back button + Offline ready badge
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back, color: AppColors.textDark),
                    ),
                    Spacer(),
                    MyPillWidget(
                      icon: Icons.check_circle_outline,
                      text: "TREK GUIDE",
                      backgroundColor: AppColors.lightGreen,
                      textColor: Color(0xFF002204),
                    ),
                  ],
                ), // Row
                SizedBox(height: 8),

                // Title
                Row(
                  children: [
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.6,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppColors.darkGreen.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.shield_outlined,
                        size: 12,
                        color: AppColors.darkGreen,
                      ),
                    ),
                  ],
                ), // Row
                Text(
                  "Set up your TrekMitra profile",
                  style: TextStyle(fontSize: 14, color: AppColors.textGrey),
                ),
                SizedBox(height: 24),

                // Trek info card
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.landscape,
                          size: 22,
                          color: AppColors.darkGreen,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Explore the Himalayas",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.48,
                                color: AppColors.textDark,
                              ),
                            ),
                            Text(
                              "Routes, permits, costs and best seasons",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Green dot
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.darkGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ), // Row
                ), // Container
                SizedBox(height: 24),

                // Full name
                MyTextFormFieldWidget(
                  controller: fullNameController,
                  labelText: "Full Name",
                  hintText: "Gautam Buddha",
                  prefixIcon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  validator: UserModel.validateFullName,
                ),
                _gap,

                // Email
                MyTextFormFieldWidget(
                  controller: emailController,
                  labelText: "Email",
                  hintText: "buddha@example.com",
                  prefixIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  validator: UserModel.validateEmail,
                ),
                _gap,

                // Password
                MyTextFormFieldWidget(
                  controller: passwordController,
                  labelText: "Password",
                  hintText: "At least 8 characters",
                  prefixIcon: Icons.lock_outline,
                  isObscure: true,
                  validator: UserModel.validatePassword,
                ),
                _gap,

                // Confirm password
                MyTextFormFieldWidget(
                  controller: confirmPasswordController,
                  labelText: "Confirm Password",
                  hintText: "Re-enter password",
                  prefixIcon: Icons.verified_user_outlined,
                  isObscure: true,
                  validator: (value) => UserModel.validateConfirmPassword(
                    value,
                    passwordController.text,
                  ),
                ),
                _gap,

                // Security question (pachi password reset ko lagi)
                ListenableBuilder(
                  listenable: viewModel,
                  builder: (context, _) => MyDropdownWidget(
                    labelText: "Security Question",
                    hintText: "Choose a question",
                    prefixIcon: Icons.help_outline,
                    items: securityQuestions,
                    value: viewModel.selectedQuestion,
                    onChanged: viewModel.selectQuestion,
                    validator: (value) => value == null
                        ? "Please choose a security question"
                        : null,
                  ),
                ),
                _gap,

                // Security answer
                MyTextFormFieldWidget(
                  controller: answerController,
                  labelText: "Security Answer",
                  hintText: "Not case-sensitive",
                  prefixIcon: Icons.question_answer_outlined,
                  validator: UserModel.validateSecurityAnswer,
                ),
                SizedBox(height: 24),

                // Register button
                MyButtonWidget(
                  text: "Register",
                  icon: Icons.hiking,
                  onPressed: signup,
                ),
                SizedBox(height: 4),

                // Sign in link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(fontSize: 14, color: AppColors.textGrey),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.darkGreen,
                      ),
                      child: Text(
                        "Sign In",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ), // Row
                // Privacy note
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_person_outlined,
                      size: 12,
                      color: AppColors.textLight,
                    ),
                    SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        "Your account details are saved only on this device.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textLight,
                        ),
                      ),
                    ),
                  ],
                ), // Row
                SizedBox(height: 16),
              ],
            ), // Column
          ), // SingleChildScrollView
        ), // Form
      ), // SafeArea
    ); // Scaffold
  }
}
