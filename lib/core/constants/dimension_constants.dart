import 'package:flutter/material.dart';

class DimensionConstants {
  // Padding ve Margin Değerleri
  static const double paddingXXS = 2.0;
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingMS = 20.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  static const double paddingXXL = 48.0;
  
  // Border Radius Değerleri
  static const double radiusXS = 4.0;
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusXXL = 32.0;

  static const double borderWidthXS = 0.5;
  static const double borderWidthS = 1.0;
  static const double borderWidthM = 1.5;
  static const double borderWidthL = 2.0;
  static const double borderWidthXL = 2.5;
  static const double borderWidthXXL = 3.0;
  
  // Icon Boyutları
  static const double iconSizeXS = 16.0;
  static const double iconSizeS = 20.0;
  static const double iconSizeM = 24.0;
  static const double iconSizeL = 32.0;
  static const double iconSizeXL = 48.0;
  static const double iconSizeXXL = 64.0;
  
  // Button Boyutları
  static const double buttonHeightS = 36.0;
  static const double buttonHeightM = 48.0;
  static const double buttonHeightL = 56.0;
  static const double buttonHeightXL = 64.0;
  
  // Text Field Boyutları
  static const double textFieldHeight = 48.0;
  static const double textFieldBorderWidth = 0.2;
  static const double textFieldBorderRadius = 18.0;
  
  // Card Boyutları
  static const double cardRadius = 12.0;
  static const double cardElevation = 4.0;
  static const double cardPadding = 16.0;
  
  // Image Boyutları
  static const double posterAspectRatio = 1 / 1.50; // 1:1.75 oranı
  static const double bannerAspectRatio = 16 / 9; // 16:9 oranı
  static const double thumbnailAspectRatio = 1 / 1; // 1:1 oranı
  
  // Movie Card Boyutları
  static const double movieCardWidth = 172.0;
  static const double movieCardHeight = 190.0;
  static const double movieCardRadius = 8.0;
  
  // Banner Boyutları
  static const double bannerHeight = 200.0;
  static const double bannerRadius = 12.0;
  
  // Bottom Navigation Bar
  static const double bottomNavHeight = 100.0;
  static const double bottomNavButtonHeight = 48.0;
  static const double bottomNavIconSize = 24.0;
  
  // App Bar
  static const double appBarHeight = 56.0;
  static const double appBarElevation = 4.0;
  
  // Divider
  static const double dividerHeight = 1.0;
  static const double dividerThickness = 0.5;
  
  // Progress Indicator
  static const double progressIndicatorSize = 24.0;
  static const double progressIndicatorStrokeWidth = 2.0;
  
  // Avatar Boyutları
  static const double avatarSizeXS = 24.0;
  static const double avatarSizeS = 32.0;
  static const double avatarSizeM = 48.0;
  static const double avatarSizeL = 64.0;
  static const double avatarSizeXL = 96.0;
  static const double avatarSizeXXL = 128.0;
  
  // Rating Star Boyutları
  static const double ratingStarSize = 16.0;
  static const double ratingStarSpacing = 2.0;
  
  // Floating Action Button
  static const double fabSize = 56.0;
  static const double fabMiniSize = 40.0;
  
  // Snackbar
  static const double snackbarHeight = 48.0;
  static const double snackbarRadius = 8.0;
  
  // Dialog
  static const double dialogRadius = 16.0;
  static const double dialogPadding = 24.0;
  
  // Bottom Sheet
  static const double bottomSheetRadius = 16.0;
  static const double bottomSheetHandleHeight = 4.0;
  static const double bottomSheetHandleWidth = 40.0;
  
  // Category Specific Dimensions
  static const double categoryCardRadius = 8.0;
  static const double categoryCardElevation = 2.0;
  static const double categoryCardMargin = 8.0;
  static const double categoryTreeIndent = 20.0;
  static const double categoryStatusBadgeRadius = 12.0;
  static const double categorySearchBarRadius = 12.0;
  static const double categoryFormSpacing = 16.0;
  static const double categoryDetailInfoWidth = 120.0;

  static double h(BuildContext context, double value) {
    return MediaQuery.of(context).size.height * value;
  }

  static double w(BuildContext context, double value) {
    return MediaQuery.of(context).size.width * value;
  }
}
