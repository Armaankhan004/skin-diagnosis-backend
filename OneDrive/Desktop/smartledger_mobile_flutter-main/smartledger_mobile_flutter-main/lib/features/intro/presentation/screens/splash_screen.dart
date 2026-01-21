import 'package:flutter/material.dart';
import 'package:smartledger_ai_flutter/core/theme/app_colors.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _currentStage = 0;

  @override
  void initState() {
    super.initState();
    _startAnimationSequence();
  }

  Future<void> _startAnimationSequence() async {
    // Stage 1: Blank Screen (starts immediately)
    await Future.delayed(const Duration(milliseconds: 1000));

    // Stage 2: Icon Only
    if (mounted) setState(() => _currentStage = 1);
    await Future.delayed(const Duration(milliseconds: 1500));

    // Stage 3: Full Logo (3rd screen loading.png)
    if (mounted) setState(() => _currentStage = 2);
    await Future.delayed(const Duration(milliseconds: 2000));

    // Navigate to Login
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 800),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        child: _buildStageWidget(),
      ),
    );
  }

  Widget _buildStageWidget() {
    switch (_currentStage) {
      case 0:
        // Stage 1: Blank Dark Blue Screen
        return Container(
          key: const ValueKey('stage1'),
          color: AppColors.darkBlue,
        );
      case 1:
        // Stage 2: Logo Icon
        return Center(
          key: const ValueKey('stage2'),
          child: Image.asset(
            'img/loading.png', // Ensure this is your icon (2nd photo)
            width: 100, // Adjust size as needed
            height: 100,
          ),
        );
      case 2:
        // Stage 3: Full Screen Image
        return SizedBox.expand(
          key: const ValueKey('stage3'),
          child: Image.asset(
            'img/3rd screen loading.png', // Explicit path requested
            fit: BoxFit.cover, // Ensures it covers the full screen seamlessly
          ),
        );
      default:
        return Container(color: AppColors.darkBlue);
    }
  }
}
