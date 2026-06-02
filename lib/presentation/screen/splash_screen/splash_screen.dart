import 'package:flutter/material.dart';
import 'package:llm_chatbot_app/presentation/screen/chat_screen/chat_screen.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_strings.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
// SingleTickerProviderStateMixin hoche -> tick tick sound
class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // animation controller hoche -> Clock
  late AnimationController _animationController;
  // fadeAnim hoche -> kata of Clock
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Start button of Clock
    _animationController.forward();

    // hold this page few seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ChatScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: Column(
            spacing: 24,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: .circle,
                ),
                child: Icon(
                  Icons.smart_toy_outlined,
                  size: 56,
                  color: Colors.white,
                ),
              ),
              Text(
                AppStrings.appName,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}