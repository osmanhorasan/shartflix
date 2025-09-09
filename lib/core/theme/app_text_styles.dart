import 'package:flutter/material.dart';
import '../utils/responsive_font_scaling.dart';

class AppTextStyles {
  // Font Family
  static const String fontFamily = 'Roboto';

  // Font Weights
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;

  // Headings
  static const TextStyle h1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: bold,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: bold,
    height: 1.3,
    letterSpacing: -0.3,
  );

  static const TextStyle h3 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: semiBold,
    height: 1.3,
    letterSpacing: -0.2,
  );

  static const TextStyle h4 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: semiBold,
    height: 1.4,
    letterSpacing: -0.1,
  );

  static const TextStyle h5 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: medium,
    height: 1.4,
    letterSpacing: 0,
  );

  static const TextStyle h6 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: medium,
    height: 1.4,
    letterSpacing: 0,
  );

  // Body Text
  static const TextStyle body1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: regular,
    height: 1.5,
    letterSpacing: 0.15,
  );

  static const TextStyle body2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.4,
    letterSpacing: 0.25,
  );

  static const TextStyle body3 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.3,
    letterSpacing: 0.4,
  );

  // Caption
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.3,
    letterSpacing: 0.4,
  );

  static const TextStyle caption2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: regular,
    height: 1.2,
    letterSpacing: 0.5,
  );

  // Button Text
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.2,
    letterSpacing: 0.1,
  );

  static const TextStyle buttonLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: medium,
    height: 1.2,
    letterSpacing: 0.1,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: medium,
    height: 1.2,
    letterSpacing: 0.1,
  );

  // App Bar Title
  static const TextStyle appBarTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: semiBold,
    height: 1.2,
    letterSpacing: 0.15,
  );

  // Navigation
  static const TextStyle navigation = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: medium,
    height: 1.2,
    letterSpacing: 0.5,
  );

  // Overline
  static const TextStyle overline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: medium,
    height: 1.2,
    letterSpacing: 1.5,
  );

  // Subtitle
  static const TextStyle subtitle1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: medium,
    height: 1.4,
    letterSpacing: 0.15,
  );

  static const TextStyle subtitle2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.4,
    letterSpacing: 0.1,
  );

  // Movie/Show Specific Styles
  static const TextStyle movieTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: bold,
    height: 1.2,
    letterSpacing: -0.2,
  );

  static const TextStyle movieSubtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.3,
    letterSpacing: 0.1,
  );

  static const TextStyle movieDescription = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.4,
    letterSpacing: 0.25,
  );

  static const TextStyle movieRating = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: medium,
    height: 1.2,
    letterSpacing: 0.1,
  );

  static const TextStyle movieYear = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.2,
    letterSpacing: 0.1,
  );

  static const TextStyle movieDuration = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.2,
    letterSpacing: 0.1,
  );

  static const TextStyle movieGenre = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: medium,
    height: 1.2,
    letterSpacing: 0.1,
  );

  // Search Styles
  static const TextStyle searchPlaceholder = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: regular,
    height: 1.4,
    letterSpacing: 0.15,
  );

  static const TextStyle searchResult = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: medium,
    height: 1.4,
    letterSpacing: 0.15,
  );

  // Error Styles
  static const TextStyle errorTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: semiBold,
    height: 1.3,
    letterSpacing: 0.15,
  );

  static const TextStyle errorMessage = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.4,
    letterSpacing: 0.25,
  );

  // Success Styles
  static const TextStyle successTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: semiBold,
    height: 1.3,
    letterSpacing: 0.15,
  );

  static const TextStyle successMessage = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.4,
    letterSpacing: 0.25,
  );

  // Loading Styles
  static const TextStyle loadingText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.4,
    letterSpacing: 0.25,
  );

  // Profile Styles
  static const TextStyle profileName = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 1.2,
    letterSpacing: -0.2,
  );

  static const TextStyle profileEmail = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 1.4,
    letterSpacing: 0.15,
  );

  static const TextStyle profileSection = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: semiBold,
    height: 1.3,
    letterSpacing: 0.15,
  );

  // Settings Styles
  static const TextStyle settingsTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: medium,
    height: 1.4,
    letterSpacing: 0.15,
  );

  static const TextStyle settingsSubtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.4,
    letterSpacing: 0.25,
  );

  // Complete Text Theme
  static const TextTheme textTheme = TextTheme(
    displayLarge: h1,
    displayMedium: h2,
    displaySmall: h3,
    headlineLarge: h4,
    headlineMedium: h5,
    headlineSmall: h6,
    titleLarge: subtitle1,
    titleMedium: subtitle2,
    titleSmall: button,
    bodyLarge: body1,
    bodyMedium: body2,
    bodySmall: body3,
    labelLarge: button,
    labelMedium: caption,
    labelSmall: caption2,
  );

  // Helper Methods
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }

  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }

  static TextStyle withOpacity(TextStyle style, double opacity) {
    return style.copyWith(color: style.color?.withValues(alpha: opacity));
  }

  // Responsive Helper Methods
  static TextStyle responsive(BuildContext context, TextStyle baseStyle) {
    final scaledFontSize = ResponsiveFontScaling.scaleFontSize(
      context, 
      baseStyle.fontSize ?? 14.0,
    );
    return baseStyle.copyWith(fontSize: scaledFontSize);
  }

  static TextStyle responsiveWithCustomScale(
    BuildContext context, 
    TextStyle baseStyle, {
    double? smallScreenFactor,
    double? mediumScreenFactor,
    double? largeScreenFactor,
    double? extraLargeScreenFactor,
  }) {
    final customScaleFactor = ResponsiveFontScaling.getCustomScaleFactor(
      context,
      smallScreenFactor: smallScreenFactor,
      mediumScreenFactor: mediumScreenFactor,
      largeScreenFactor: largeScreenFactor,
      extraLargeScreenFactor: extraLargeScreenFactor,
    );
    final scaledFontSize = (baseStyle.fontSize ?? 14.0) * customScaleFactor;
    return baseStyle.copyWith(fontSize: scaledFontSize);
  }

  // Responsive Text Styles - Headings
  static TextStyle h1Responsive(BuildContext context) => responsive(context, h1);
  static TextStyle h2Responsive(BuildContext context) => responsive(context, h2);
  static TextStyle h3Responsive(BuildContext context) => responsive(context, h3);
  static TextStyle h4Responsive(BuildContext context) => responsive(context, h4);
  static TextStyle h5Responsive(BuildContext context) => responsive(context, h5);
  static TextStyle h6Responsive(BuildContext context) => responsive(context, h6);

  // Responsive Text Styles - Body Text
  static TextStyle body1Responsive(BuildContext context) => responsive(context, body1);
  static TextStyle body2Responsive(BuildContext context) => responsive(context, body2);
  static TextStyle body3Responsive(BuildContext context) => responsive(context, body3);

  // Responsive Text Styles - Caption
  static TextStyle captionResponsive(BuildContext context) => responsive(context, caption);
  static TextStyle caption2Responsive(BuildContext context) => responsive(context, caption2);

  // Responsive Text Styles - Button
  static TextStyle buttonResponsive(BuildContext context) => responsive(context, button);
  static TextStyle buttonLargeResponsive(BuildContext context) => responsive(context, buttonLarge);
  static TextStyle buttonSmallResponsive(BuildContext context) => responsive(context, buttonSmall);

  // Responsive Text Styles - App Bar
  static TextStyle appBarTitleResponsive(BuildContext context) => responsive(context, appBarTitle);

  // Responsive Text Styles - Navigation
  static TextStyle navigationResponsive(BuildContext context) => responsive(context, navigation);

  // Responsive Text Styles - Movie/Show Specific
  static TextStyle movieTitleResponsive(BuildContext context) => responsive(context, movieTitle);
  static TextStyle movieSubtitleResponsive(BuildContext context) => responsive(context, movieSubtitle);
  static TextStyle movieDescriptionResponsive(BuildContext context) => responsive(context, movieDescription);
  static TextStyle movieRatingResponsive(BuildContext context) => responsive(context, movieRating);
  static TextStyle movieYearResponsive(BuildContext context) => responsive(context, movieYear);
  static TextStyle movieDurationResponsive(BuildContext context) => responsive(context, movieDuration);
  static TextStyle movieGenreResponsive(BuildContext context) => responsive(context, movieGenre);

  // Responsive Text Styles - Search
  static TextStyle searchPlaceholderResponsive(BuildContext context) => responsive(context, searchPlaceholder);
  static TextStyle searchResultResponsive(BuildContext context) => responsive(context, searchResult);

  // Responsive Text Styles - Error & Success
  static TextStyle errorTitleResponsive(BuildContext context) => responsive(context, errorTitle);
  static TextStyle errorMessageResponsive(BuildContext context) => responsive(context, errorMessage);
  static TextStyle successTitleResponsive(BuildContext context) => responsive(context, successTitle);
  static TextStyle successMessageResponsive(BuildContext context) => responsive(context, successMessage);

  // Responsive Text Styles - Loading
  static TextStyle loadingTextResponsive(BuildContext context) => responsive(context, loadingText);

  // Responsive Text Styles - Profile
  static TextStyle profileNameResponsive(BuildContext context) => responsive(context, profileName);
  static TextStyle profileEmailResponsive(BuildContext context) => responsive(context, profileEmail);
  static TextStyle profileSectionResponsive(BuildContext context) => responsive(context, profileSection);

  // Responsive Text Styles - Settings
  static TextStyle settingsTitleResponsive(BuildContext context) => responsive(context, settingsTitle);
  static TextStyle settingsSubtitleResponsive(BuildContext context) => responsive(context, settingsSubtitle);

  // Responsive Text Styles - Subtitle
  static TextStyle subtitle1Responsive(BuildContext context) => responsive(context, subtitle1);
  static TextStyle subtitle2Responsive(BuildContext context) => responsive(context, subtitle2);

  // Responsive Text Styles - Overline
  static TextStyle overlineResponsive(BuildContext context) => responsive(context, overline);

  // Responsive Text Theme
  static TextTheme textThemeResponsive(BuildContext context) {
    return TextTheme(
      displayLarge: h1Responsive(context),
      displayMedium: h2Responsive(context),
      displaySmall: h3Responsive(context),
      headlineLarge: h4Responsive(context),
      headlineMedium: h5Responsive(context),
      headlineSmall: h6Responsive(context),
      titleLarge: subtitle1Responsive(context),
      titleMedium: subtitle2Responsive(context),
      titleSmall: buttonResponsive(context),
      bodyLarge: body1Responsive(context),
      bodyMedium: body2Responsive(context),
      bodySmall: body3Responsive(context),
      labelLarge: buttonResponsive(context),
      labelMedium: captionResponsive(context),
      labelSmall: caption2Responsive(context),
    );
  }
}
