import 'package:flutter/material.dart';

class AppColors {
  /// -------------------------------------------------------------------------
  /// 🎨 LIGHT THEME
  /// -------------------------------------------------------------------------
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFFFFFFF), // Beyaz arka plan
    primary: Color(0xFFE50914), // Shartflix Red
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF5949E6), // Mor accent
    onSecondary: Color(0xFFFFFFFF),
    tertiary: Color(0xFFF5F5F5), // Açık gri
    onTertiary: Color(0xFF000000),
    error: Color(0xFFE50914),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFF8F9FA), // Açık yüzey
    onSurface: Color(0xFF000000),
    outline: Color(0xFFE0E0E0),
    outlineVariant: Color(0xFFCCCCCC),
    shadow: Color(0x1A000000),
    scrim: Color(0x52000000),
    inverseSurface: Color(0xFF121212),
    onInverseSurface: Color(0xFFFFFFFF),
    inversePrimary: Color(0xFF6F060B),
    surfaceTint: Color(0xFFE50914),
  );

  /// -------------------------------------------------------------------------
  /// 🎨 DARK THEME
  /// -------------------------------------------------------------------------
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF140708), // Koyu arka plan
    primary: Color(0xFFE50914),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF5949E6),
    onSecondary: Color(0xFFFFFFFF),
    tertiary: Color(0xFF2A2A2A), // Koyu gri
    onTertiary: Color(0xFFFFFFFF),
    error: Color(0xFFE50914),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFF1E1E1E),
    onSurface: Color(0xFFFFFFFF),
    outline: Color(0xFF444444),
    outlineVariant: Color(0xFF808080),
    shadow: Color(0xFF000000),
    scrim: Color(0xAA000000),
    inverseSurface: Color(0xFFFFFFFF),
    onInverseSurface: Color(0xFF000000),
    inversePrimary: Color(0xFFE50914),
    surfaceTint: Color(0xFF6F060B),
  );

  // Status Colors
  static const Color success = Color(0xFF00AE40);
  static const Color info = Color(0xFF004CE8);
  static const Color warning = Color(0xFFFFBE16);
  static const Color error = Color(0xFFE50914);

  static RadialGradient activeButtonGradientRadial(BuildContext context) =>
      RadialGradient(
        center: const Alignment(0.0, -1.0),
        radius: 2,
        colors: [
          Theme.of(context).colorScheme.primary,
          Theme.of(context).colorScheme.surfaceTint,
        ],
        stops: const [0.0, 1.0],
      );

  static LinearGradient activeGradient(BuildContext context) => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Theme.of(context).colorScheme.primary,
      Theme.of(context).colorScheme.inversePrimary,
    ],
  );

  static RadialGradient normalGradient(BuildContext context) => RadialGradient(
    center: const Alignment(0.0, -1.0),
    radius: 5.0,
    colors: [
      Theme.of(context).colorScheme.primary,
      Theme.of(context).colorScheme.inversePrimary,
    ],
    stops: const [0.0, 1.0],
  );

  static RadialGradient logoGradient(BuildContext context) => RadialGradient(
    center: Alignment(0.0, -1.0), // 50% 0%
    radius: 1.0,
    colors: [
      Theme.of(context).colorScheme.primary, // #E50914
      Theme.of(context).colorScheme.surfaceTint, // #7F050B
    ],
    stops: [0.0, 1.0],
  );

  static RadialGradient borderGradient(BuildContext context) => RadialGradient(
    center: const Alignment(0.0, -1.0),
    radius: 1.0,
    colors: [
      Theme.of(context).colorScheme.onPrimary,
      Theme.of(context).colorScheme.primary.withOpacity(0.90),
    ],
    stops: const [0.0, 1.0],
  );

  static LinearGradient defaultGradient(BuildContext context) => LinearGradient(
    begin: Alignment.bottomCenter, // 0deg → yukarı doğru
    end: Alignment.topCenter,
    colors: [
      Color(0xFF090909), // #090909
      Theme.of(context).colorScheme.surfaceTint, // #3F0306
    ],
    stops: [0.6, 1.0], // CSS'deki %40 ve %100'e karşılık
  );

  static RadialGradient shineEffectGradient(
    BuildContext context, {
    double startAlpha = 1.0,
    double endAlpha = 0.0,
  }) => RadialGradient(
    radius: 1, // gradient kapsama alanı
    colors: [
      Theme.of(context).colorScheme.primary, // kırmızı (#FF1B1B)
      Theme.of(context).colorScheme.primary.withValues(
        alpha: 0,
      ), // şeffaf koyu kırmızı (0x00 → alpha = 0)
    ],
    stops: [0.1, 0.75], // geçiş noktaları
    center:
        Alignment.topCenter, // merkez (istersen Alignment.center yapabilirsin)
  );

  static RadialGradient offerBonusGradient(
    BuildContext context, {
    double startAlpha = 0.10,
    double endAlpha = 0.03,
  }) => RadialGradient(
    center: Alignment(0.09, 0.0), // CSS: 54.56% 50%
    radius: 1.7, // CSS: 46.54% 166.29% → yaklaşık
    colors: [
      Theme.of(
        context,
      ).colorScheme.onPrimary.withValues(alpha: 0.1), // rgba(255,255,255,0.1)
      Theme.of(
        context,
      ).colorScheme.onPrimary.withValues(alpha: 0.03), // rgba(255,255,255,0.03)
    ],
    stops: [0.0, 1.0],
  );

  // Jeton Offer Card Gradients
  static RadialGradient jetonOfferCardGradient(BuildContext context) =>
      RadialGradient(
        center: Alignment(-0.47, -0.70), // CSS: 26.44% 15.22%
        radius: 1.5, // CSS: 144.56% 76.1% → yaklaşık karşılık
        colors: [
          Theme.of(context).colorScheme.surfaceTint, // #6F060B
          Theme.of(context).colorScheme.primary, // #E50914
        ],
        stops: [0.0, 1.0],
      );

  static RadialGradient jetonOfferBadgeGradientSecondary(
    BuildContext context,
  ) => RadialGradient(
    center: Alignment(-0.47, -0.70), // CSS: 26.44% 15.22%
    radius: 1.5, // CSS: 144.56% 76.1% → yaklaşık değer
    colors: [
      Theme.of(context).colorScheme.secondary, // #5949E6
      Theme.of(context).colorScheme.primary, // #E50914
    ],
    stops: [0.0, 1.0],
  );
}
