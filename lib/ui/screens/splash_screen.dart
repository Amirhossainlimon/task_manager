import 'package:flutter/material.dart';
import '../controller/auth_controller.dart';
import '../utils/assets_paths.dart';
import '../widget/screen_background.dart';
import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async {
    await Future.delayed(const Duration(seconds: 3));


    final bool isLoggedIn = await AuthController.isUserLoggeIn();

    if (!mounted) return;

    if (isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/NavBar');
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Center(

          child: Image.network(
            AssetPaths.logoUrl,
            height: 100,
            fit: BoxFit.contain,

            errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.task_alt, size: 80, color: Colors.green),
          ),
        ),
      ),
    );
  }
}