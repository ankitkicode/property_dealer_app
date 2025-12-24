import 'package:flutter/material.dart';

/// Clean Minimalist Color Palette - Based on Reference Design
class AppColors {
  // Primary Colors - Clean & Subtle
  static const Color primary = Color(0xFF2D3142); // Dark Navy/Charcoal
  static const Color primaryLight = Color(0xFF4F5D75);
  static const Color primaryDark = Color(0xFF1A1F2E);
  
  // Accent Colors - Subtle & Professional
  static const Color accent = Color(0xFFEF8354); // Warm Orange accent
  static const Color accentLight = Color(0xFFF4A261);
  static const Color accentDark = Color(0xFFE76F51);
  
  // Background Colors - Clean White/Light
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F3F5);
  
  // Text Colors - Strong Hierarchy
  static const Color textPrimary = Color(0xFF1A1F2E);
  static const Color textSecondary = Color(0xFF4F5D75);
  static const Color textTertiary = Color(0xFF8B95A5);
  
  // Category Colors
  static const Color buy = Color(0xFF2A9D8F); // Teal
  static const Color rent = Color(0xFF264653); // Dark Cyan
  static const Color commercial = Color(0xFFE76F51); // Coral
  static const Color plot = Color(0xFFF4A261); // Sand
  
  // Semantic Colors
  static const Color success = Color(0xFF2A9D8F);
  static const Color error = Color(0xFFE63946);
  static const Color warning = Color(0xFFF4A261);
  static const Color info = Color(0xFF457B9D);
  
  // Neutral Palette
  static const Color black = Color(0xFF1A1F2E);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey50 = Color(0xFFF8F9FA);
  static const Color grey100 = Color(0xFFF1F3F5);
  static const Color grey200 = Color(0xFFE9ECEF);
  static const Color grey300 = Color(0xFFDEE2E6);
  static const Color grey400 = Color(0xFFCED4DA);
  static const Color grey500 = Color(0xFFADB5BD);
  static const Color grey600 = Color(0xFF6C757D);
  static const Color grey700 = Color(0xFF495057);
  static const Color grey800 = Color(0xFF343A40);
  static const Color grey900 = Color(0xFF212529);
  
  // Subtle Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2D3142), Color(0xFF4F5D75)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFEF8354), Color(0xFFF4A261)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF2A9D8F), Color(0xFF52B69A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Soft Overlay Gradient for Images
  static const LinearGradient imageOverlay = LinearGradient(
    colors: [
      Color(0x00000000),
      Color(0x80000000),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  // Shimmer for Loading
  static const LinearGradient shimmerGradient = LinearGradient(
    colors: [
      Color(0xFFF1F3F5),
      Color(0xFFFFFFFF),
      Color(0xFFF1F3F5),
    ],
    stops: [0.0, 0.5, 1.0],
    begin: Alignment(-1.0, 0.0),
    end: Alignment(1.0, 0.0),
  );
}
