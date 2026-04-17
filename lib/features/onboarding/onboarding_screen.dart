import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../shared/widgets/primary_button.dart';
import '../auth/login_screen.dart';
import 'models/onboarding_data.dart';
import 'widgets/onboarding_page.dart';

/// Three-page onboarding flow using a PageView.
/// Pages: Welcome → Rent Easily → Find Your Dream Home
/// Matches screenshots 2 & 3. Navigates to LoginScreen on completion.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // --- Page content definitions ---
  static const List<OnboardingData> _pages = [
    // Page 0 — Welcome intro
    OnboardingData(
      imagePath: 'assets/Onbording1.jpg',
      title: 'مرحباً في ',
      highlightedWord: 'مستأجر',
      description:
          'منصتك الأولى للعثور على السكن المثالي الذي يناسب احتياجاتك وأسلوب حياتك.',
      badgeLabel: 'VERIFIED',
      badgeValue: 'عقارات موثقة',
      badgeIcon: Icons.verified_rounded,
      badgeIconColor: AppColors.teal,
      badgeOnRight: false,
      showLogoInHeader: false,
    ),
    // Page 1 — Rent with ease (screenshot 3)
    OnboardingData(
      imagePath: 'assets/onboarding _2.webp',
      title: 'استأجر ',
      highlightedWord: 'بسهولة',
      description:
          'خيارات متنوعة للشقق والمكاتب تناسب احتياجاتك وتطلعاتك لمستقبل أفضل',
      badgeLabel: 'عقارات متاحة',
      badgeValue: '+2,500 شقة',
      badgeIcon: Icons.apartment_rounded,
      badgeIconColor: AppColors.teal,
      badgeOnRight: true,
      showLogoInHeader: true,
    ),
    // Page 2 — Find your dream home (screenshot 2)
    OnboardingData(
      imagePath: 'assets/Onbording1.jpg',
      title: 'ابحث عن منزل ',
      highlightedWord: 'أحلامك',
      description:
          'اكتشف آلاف العقارات المتاحة للبيع في أفضل المواقع المختارة بعناية لتناسب أسلوب حياتك.',
      badgeLabel: 'PREMIUM',
      badgeValue: 'عقارات موثقة',
      badgeIcon: Icons.shield_rounded,
      badgeIconColor: AppColors.teal,
      badgeOnRight: false,
      showLogoInHeader: false,
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  void _nextPage() {
    if (_isLastPage) {
      _goToLogin();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Adaptive vertical spacing — shrinks on smaller devices
    final screenH = MediaQuery.sizeOf(context).height;
    final vSpace = screenH < 700 ? 16.0 : 28.0;
    final bottomPad = screenH < 700 ? 12.0 : 20.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 8),

              // --- Header row: Skip (left) + optional Logo (right) ---
              _buildHeader(),

              const SizedBox(height: 16),

              // --- PageView ---
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _pages.length,
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  itemBuilder: (_, index) =>
                      OnboardingPage(data: _pages[index]),
                ),
              ),

              SizedBox(height: vSpace),

              // --- Page indicator dots ---
              SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  dotColor: AppColors.border,
                  activeDotColor: AppColors.primary,
                  dotHeight: 8,
                  dotWidth: 8,
                  expansionFactor: 3.5,
                  spacing: 6,
                ),
              ),

              SizedBox(height: vSpace),

              // --- Bottom navigation buttons ---
              _buildBottomNav(),

              SizedBox(height: bottomPad),
            ],
          ),
        ),
      ),
    );
  }

  /// Top header: Skip button on left, optional مستأجر logo on right.
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Skip button (always visible)
        TextButton(
          onPressed: _goToLogin,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.textGrey,
            padding: const EdgeInsets.symmetric(horizontal: 4),
          ),
          child: Text('تخطي',
              style: AppTextStyles.bodyLG.copyWith(
                color: AppColors.textGrey,
                fontWeight: FontWeight.w600,
              )),
        ),

        // Logo (only on pages where showLogoInHeader is true)
        AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _pages[_currentPage].showLogoInHeader ? 1.0 : 0.0,
          child: Text('مستأجر', style: AppTextStyles.logoTextSM),
        ),
      ],
    );
  }

  /// Bottom navigation: CTA "التالي" + optional back arrow (page 2+).
  Widget _buildBottomNav() {
    final showBackButton = _currentPage > 0;

    if (!showBackButton) {
      return PrimaryButton(
        label: 'التالي  ←',
        onPressed: _nextPage,
      );
    }

    // Row: CTA button (flex) + back arrow circle
    return Row(
      children: [
        // Main CTA
        Expanded(
          child: PrimaryButton(
            label: _isLastPage ? 'ابدأ الآن  ←' : 'التالي  ←',
            onPressed: _nextPage,
          ),
        ),
        const SizedBox(width: 12),

        // Back circle button
        GestureDetector(
          onTap: _previousPage,
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.cardWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: const Icon(
              Icons.arrow_forward_rounded,
              color: AppColors.textGrey,
            ),
          ),
        ),
      ],
    );
  }
}
