import 'package:flutter/material.dart';
import '../onboarding/onboarding_screen.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';

/// Animated splash screen shown for 3 seconds before navigating to onboarding.
/// Matches screenshot 1: logo + app name + tagline + footer text.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    // Fade + scale animation for the logo/title group
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleAnim = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();

    // Navigate to onboarding after splash duration
    Future.delayed(const Duration(seconds: 3), _goToOnboarding);
  }

  void _goToOnboarding() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const OnboardingScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // --- Faint architectural background (low-opacity onboarding image) ---
          Opacity(
            opacity: 0.07,
            child: Image.asset(
              'assets/Onbording1.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // --- Subtle gradient overlay ---
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFF4F6FB),
                  Color(0xFFEDF0F8),
                  Color(0xFFF4F6FB),
                ],
              ),
            ),
          ),

          // --- Center content: logo + name + tagline ---
          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo image (the blue house + key badge icon)
                    Image.asset(
                      'assets/logo.webp',
                      width: 160,
                      height: 160,
                    ),
                    const SizedBox(height: 20),

                    // App name
                    Text('مستأجر', style: AppTextStyles.displayLarge),

                    const SizedBox(height: 8),

                    // Tagline
                    Text(
                      'القيمة الحقيقية للسكن',
                      style: AppTextStyles.bodyLG.copyWith(
                        color: AppColors.textGrey,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // --- Footer ---
          Positioned(
            bottom: 48,
            left: 24,
            right: 24,
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                children: [
                  // Blue decorative divider line
                  Container(
                    height: 2,
                    width: 120,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'POWERED BY EDITORIAL REAL ESTATE FRAMEWORK',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySM.copyWith(
                      letterSpacing: 0.8,
                      color: AppColors.textGrey.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
