import 'package:flutter/material.dart';

/// Data model for a single onboarding page.
class OnboardingData {
  const OnboardingData({
    required this.imagePath,
    required this.title,
    required this.highlightedWord, // Word rendered in accent blue
    required this.description,
    required this.badgeLabel,
    required this.badgeValue,
    required this.badgeIcon,
    required this.badgeIconColor,
    this.badgeOnRight = false,
    this.showLogoInHeader = false,
  });

  final String imagePath;
  final String title;           // Title text before the highlighted word
  final String highlightedWord; // The word displayed in accent blue
  final String description;
  final String badgeLabel;      // Small caption above badge main text
  final String badgeValue;      // Main bold text on badge
  final IconData badgeIcon;
  final Color badgeIconColor;
  final bool badgeOnRight;      // Badge positioned at bottom-right vs bottom-left
  final bool showLogoInHeader;  // Show "مستأجر" logo in top-right header
}
