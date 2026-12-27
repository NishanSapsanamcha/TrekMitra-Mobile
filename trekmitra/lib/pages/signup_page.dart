import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/view_models/signup_view_model.dart';
import 'package:trekmitra/widgets/my_button_widget.dart';
import 'package:trekmitra/widgets/my_dropdown_widget.dart';
import 'package:trekmitra/widgets/my_header_widget.dart';
import 'package:trekmitra/widgets/my_textformfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final answerController = TextEditingController();

  final viewModel = SignupViewModel();
  final _formKey = GlobalKey<FormState>();

  static const _gap = SizedBox(height: 12);

  // Register button thichda
  Future<void> signup() async {
    if (viewModel.isLoading) return;
    if (!_formKey.currentState!.validate()) return;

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
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const MyHeaderWidget(
                  title: "Create Account",
                  subtitle: "Set up your TrekMitra profile",
                ),
                const SizedBox(height: 24),
                MyTextFormFieldWidget(
                  controller: fullNameController,
                  labelText: "Full Name",
                  prefixIcon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  validator: UserModel.validateFullName,
                ),
                _gap,
                MyTextFormFieldWidget(
                  controller: emailController,
                  labelText: "Email",
                  prefixIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  validator: UserModel.validateEmail,
                ),
                _gap,
                MyTextFormFieldWidget(
                  controller: passwordController,
                  labelText: "Password",
                  hintText: "At least 8 characters",
                  prefixIcon: Icons.lock_outline,
                  isObscure: true,
                  validator: UserModel.validatePassword,
                ),
                _gap,
                MyTextFormFieldWidget(
                  controller: confirmPasswordController,
                  labelText: "Confirm Password",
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
                MyTextFormFieldWidget(
                  controller: answerController,
                  labelText: "Security Answer",
                  hintText: "Not case-sensitive",
                  prefixIcon: Icons.question_answer_outlined,
                  validator: UserModel.validateSecurityAnswer,
                ),
                const SizedBox(height: 24),
                ListenableBuilder(
                  listenable: viewModel,
                  builder: (context, _) => MyButtonWidget(
                    text: "Register",
                    onPressed: viewModel.isLoading ? null : signup,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
