import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_text_styles.dart';
import '../models/onboarding_data.dart';
import 'badge_card.dart';

/// Single onboarding page layout used inside the PageView.
///
/// KEY FIX: Uses LayoutBuilder to make the hero image height responsive.
/// Prevents the "RenderFlex overflowed" error on smaller devices by adapting
/// the image height to 48% of available space (clamped to 200–340px).
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.data});

  final OnboardingData data;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive image height — 48% of available height, clamped to safe range
        final imageHeight =
            (constraints.maxHeight * 0.48).clamp(200.0, 340.0);

        return SingleChildScrollView(
          // NeverScrollable here; PageView handles the swipe gesture.
          // This only prevents RenderFlex overflow, content won't actually scroll.
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Hero image card with floating badge (responsive height)
              _HeroImageCard(data: data, imageHeight: imageHeight),

              SizedBox(height: constraints.maxHeight * 0.06),

              // Title with accent highlighted word
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _buildTitle(),
              ),

              const SizedBox(height: 12),

              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  data.description,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyLG,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Builds the title with a highlighted (accent blue) word.
  Widget _buildTitle() {
    if (data.highlightedWord.isEmpty) {
      return Text(
        data.title,
        textAlign: TextAlign.center,
        style: AppTextStyles.headingXL,
      );
    }

    return RichText(
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
      text: TextSpan(
        style: AppTextStyles.headingXL,
        children: [
          TextSpan(text: data.title),
          TextSpan(
            text: '\n${data.highlightedWord}',
            style: AppTextStyles.headingXL.copyWith(
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

/// The rounded hero image card with the overlaid floating badge.
/// Accepts a responsive [imageHeight] from the parent LayoutBuilder.
class _HeroImageCard extends StatelessWidget {
  const _HeroImageCard({required this.data, required this.imageHeight});

  final OnboardingData data;
  final double imageHeight;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main rounded image container — uses responsive imageHeight
        Container(
          height: imageHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowBlue,
                blurRadius: 32,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.asset(
              data.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, st) =>
                  Container(color: AppColors.inputFill),
            ),
          ),
        ),

        // Floating badge — positioned at bottom-left or bottom-right
        Positioned(
          bottom: -14,
          left: data.badgeOnRight ? null : 16,
          right: data.badgeOnRight ? 16 : null,
          child: BadgeCard(
            label: data.badgeLabel,
            value: data.badgeValue,
            icon: data.badgeIcon,
            iconColor: data.badgeIconColor,
          ),
        ),
      ],
    );
  }
}
