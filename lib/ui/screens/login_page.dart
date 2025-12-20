import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:project_app/ui/screens/sign_up_screen.dart';
import '../../data/models/user_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../controller/auth_controller.dart';
import '../utils/assets_paths.dart';
import '../widget/screen_background.dart';
import 'forget_password_email_verify.dart';
import 'main_nav_bar_holder_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _signInProgress = false;

  void _onTabSignUp() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen()));
  }

  void _onTabForgetPassword() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgetPasswordEmailVerify()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80),

                  Center(
                    child: Image.network(
                      AssetPaths.logoUrl,
                      height: 100,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 80),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text('Get Started With',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 25),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(hintText: 'Email'),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) return 'please enter your email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _passwordController,
                    decoration: const InputDecoration(hintText: 'Password'),
                    obscureText: true,
                    validator: (String? value) {
                      if (value == null || value.isEmpty) return 'please enter your password';
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  Visibility(
                    visible: !_signInProgress,
                    replacement: const Center(child: CircularProgressIndicator()),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) _signIn();
                          },
                          child: const Icon(Icons.arrow_circle_right_outlined)),
                    ),
                  ),
                  const SizedBox(height: 35),
                  Center(
                    child: Column(
                      children: [
                        TextButton(onPressed: _onTabForgetPassword, child: const Text('Forget password')),
                        RichText(
                          text: TextSpan(
                              text: "Don't have an account? ",
                              children: [
                                TextSpan(
                                    text: 'Sign Up',
                                    style: const TextStyle(color: Colors.green),
                                    recognizer: TapGestureRecognizer()..onTap = _onTabSignUp),
                              ],
                              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _signIn() async {
    setState(() => _signInProgress = true);
    Map<String, dynamic> requestBody = {
      "email": _emailController.text,
      "password": _passwordController.text,
    };
    final ApiResponse response = await ApiCaller.postRequest(url: Urls.loginUrl, body: requestBody);
    setState(() => _signInProgress = false);

    if (response.isSuccess) {
      UserModel model = UserModel.fromJson(response.responseData['data']);
      String accessToken = response.responseData['token'];
      await AuthController.saveUserData(model, accessToken);
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavBarHolderScreen()));
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response.errorMessage ?? 'Login failed')));
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}