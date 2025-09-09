import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/dimension_constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      // Color Scheme
      colorScheme: AppColors.lightColorScheme,
      // Scaffold Background
      scaffoldBackgroundColor: AppColors.lightColorScheme.onSecondary,
      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightColorScheme.surface,
        foregroundColor: AppColors.lightColorScheme.onSurface,
        elevation: DimensionConstants.appBarElevation,
        centerTitle: true,
        titleTextStyle: AppTextStyles.appBarTitle.copyWith(
          color: AppColors.lightColorScheme.onSurface,
        ),
        iconTheme: IconThemeData(
          color: AppColors.lightColorScheme.onSurface,
          size: DimensionConstants.iconSizeM,
        ),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightColorScheme.surface,
        selectedItemColor: AppColors.lightColorScheme.primary,
        unselectedItemColor: AppColors.lightColorScheme.onSurface.withValues(
          alpha: 0.6,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: AppTextStyles.caption.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTextStyles.caption,
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppColors.lightColorScheme.surface,
        elevation: DimensionConstants.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.cardRadius),
        ),
        margin: EdgeInsets.all(DimensionConstants.paddingS),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightColorScheme.primary,
          foregroundColor: AppColors.lightColorScheme.onPrimary,
          disabledBackgroundColor: AppColors.lightColorScheme.primary.withValues(alpha: 0.2),
          disabledForegroundColor: AppColors.lightColorScheme.onPrimary.withValues(alpha: 0.2),
          elevation: 2,
          padding: EdgeInsets.symmetric(
            horizontal: DimensionConstants.paddingL,
            vertical: DimensionConstants.paddingM,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DimensionConstants.radiusM),
          ),
          textStyle: AppTextStyles.button,
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
         backgroundColor: AppColors.lightColorScheme.surface,
          foregroundColor: AppColors.lightColorScheme.onPrimary,
          disabledBackgroundColor: AppColors.lightColorScheme.outline.withValues(alpha: 0.2),
          disabledForegroundColor: AppColors.lightColorScheme.onPrimary.withValues(alpha: 0.2),
          side: BorderSide(color: AppColors.lightColorScheme.outline, width: DimensionConstants.borderWidthS),
          padding: EdgeInsets.symmetric(
            horizontal: DimensionConstants.paddingL,
            vertical: DimensionConstants.paddingM,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DimensionConstants.radiusM),
          ),
          textStyle: AppTextStyles.button,
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.lightColorScheme.onPrimary,
          disabledForegroundColor: AppColors.lightColorScheme.onPrimary.withValues(alpha: 0.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: DimensionConstants.paddingM,
            vertical: DimensionConstants.paddingS,
          ),
          textStyle: AppTextStyles.button,
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightColorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.lightColorScheme.outline,
            width: DimensionConstants.textFieldBorderWidth,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.lightColorScheme.outline,
            width: DimensionConstants.textFieldBorderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.lightColorScheme.primary,
            width: DimensionConstants.textFieldBorderWidth + 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.lightColorScheme.error,
            width: DimensionConstants.textFieldBorderWidth,
          ),
        ),
        prefixIconColor: AppColors.lightColorScheme.outlineVariant,
        suffixIconColor: AppColors.lightColorScheme.outlineVariant,
        contentPadding: EdgeInsets.symmetric(
          horizontal: DimensionConstants.paddingM,
          vertical: DimensionConstants.paddingS,
        ),
        labelStyle: AppTextStyles.body2.copyWith(
          color: AppColors.lightColorScheme.onSurface.withValues(alpha: 0.7),
        ),
        hintStyle: AppTextStyles.body2.copyWith(
          color: AppColors.lightColorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),

      // Text Theme
      textTheme: AppTextStyles.textTheme.copyWith(
        bodyLarge: AppTextStyles.body1.copyWith(
          color: AppColors.lightColorScheme.onBackground,
        ),
        bodyMedium: AppTextStyles.body2.copyWith(
          color: AppColors.lightColorScheme.onBackground,
        ),
        bodySmall: AppTextStyles.caption.copyWith(
          color: AppColors.lightColorScheme.onBackground.withValues(alpha: 0.7),
        ),
        titleLarge: AppTextStyles.h1.copyWith(
          color: AppColors.lightColorScheme.onBackground,
        ),
        titleMedium: AppTextStyles.h2.copyWith(
          color: AppColors.lightColorScheme.onBackground,
        ),
        titleSmall: AppTextStyles.h3.copyWith(
          color: AppColors.lightColorScheme.onBackground,
        ),
      ),

      // Icon Theme
      iconTheme: IconThemeData(
        color: AppColors.lightColorScheme.onSurface,
        size: DimensionConstants.iconSizeM,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.lightColorScheme.outline.withValues(alpha: 0.2),
        thickness: DimensionConstants.dividerThickness,
        space: DimensionConstants.dividerHeight,
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.lightColorScheme.primary,
        foregroundColor: AppColors.lightColorScheme.onPrimary,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
        ),
      ),

      // Snackbar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.lightColorScheme.surface,
        contentTextStyle: AppTextStyles.body2.copyWith(
          color: AppColors.lightColorScheme.onSurface,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.snackbarRadius,
          ),
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.lightColorScheme.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.dialogRadius),
        ),
        titleTextStyle: AppTextStyles.h2.copyWith(
          color: AppColors.lightColorScheme.onSurface,
        ),
        contentTextStyle: AppTextStyles.body2.copyWith(
          color: AppColors.lightColorScheme.onSurface,
        ),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.lightColorScheme.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(DimensionConstants.bottomSheetRadius),
          ),
        ),
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.lightColorScheme.primary,
        linearTrackColor: AppColors.lightColorScheme.outline.withValues(
          alpha: 0.2,
        ),
        circularTrackColor: AppColors.lightColorScheme.outline.withValues(
          alpha: 0.2,
        ),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.lightColorScheme.surface,
        selectedColor: AppColors.lightColorScheme.primary,
        disabledColor: AppColors.lightColorScheme.outline.withValues(
          alpha: 0.2,
        ),
        labelStyle: AppTextStyles.caption,
        padding: EdgeInsets.symmetric(
          horizontal: DimensionConstants.paddingS,
          vertical: DimensionConstants.paddingXS,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
        ),
      ),

      // Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(
            color: AppColors.lightColorScheme.outline,
            width: DimensionConstants.borderWidthS,
          ),
        checkColor: WidgetStateProperty.all(AppColors.lightColorScheme.onPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusXS),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      // Color Scheme
      colorScheme: AppColors.darkColorScheme,
      // Scaffold Background
      scaffoldBackgroundColor: AppColors.darkColorScheme.surface,

      // App Bar Theme
      appBarTheme: AppBarTheme(       
        elevation: DimensionConstants.appBarElevation,
        centerTitle: true,
        titleTextStyle: AppTextStyles.appBarTitle.copyWith(
          color: AppColors.darkColorScheme.onSurface,
        ),
        iconTheme: IconThemeData(
          color: AppColors.darkColorScheme.onSurface,
          size: DimensionConstants.iconSizeM,
        ),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkColorScheme.surface,
        selectedItemColor: AppColors.darkColorScheme.primary,
        unselectedItemColor: AppColors.darkColorScheme.onSurface.withValues(
          alpha: 0.6,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: AppTextStyles.caption.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTextStyles.caption,
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppColors.darkColorScheme.surface,
        elevation: DimensionConstants.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.cardRadius),
        ),
        margin: EdgeInsets.all(DimensionConstants.paddingS),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkColorScheme.primary,
          foregroundColor: AppColors.darkColorScheme.onPrimary,
          disabledBackgroundColor: AppColors.darkColorScheme.primary.withValues(alpha: 0.2),
          disabledForegroundColor: AppColors.darkColorScheme.onPrimary.withValues(alpha: 0.2),
          elevation: 2,
          padding: EdgeInsets.symmetric(
            horizontal: DimensionConstants.paddingL,
            vertical: DimensionConstants.paddingM,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
          ),
          textStyle: AppTextStyles.button,
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.darkColorScheme.surface,
          foregroundColor: AppColors.darkColorScheme.onPrimary,
          disabledBackgroundColor: AppColors.darkColorScheme.outline.withValues(alpha: 0.2),
          disabledForegroundColor: AppColors.darkColorScheme.onPrimary.withValues(alpha: 0.2),
          side: BorderSide(color: AppColors.darkColorScheme.outline, width: DimensionConstants.borderWidthS),
          padding: EdgeInsets.symmetric(
            horizontal: DimensionConstants.paddingL,
            vertical: DimensionConstants.paddingM,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
          ),
          textStyle: AppTextStyles.button,
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.darkColorScheme.onPrimary,
          disabledForegroundColor: AppColors.darkColorScheme.onPrimary.withValues(alpha: 0.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: DimensionConstants.paddingM,
            vertical: DimensionConstants.paddingS,
          ),
          textStyle: AppTextStyles.button,
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkColorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.darkColorScheme.outline,
            width: DimensionConstants.borderWidthS,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.darkColorScheme.outline,
            width: DimensionConstants.borderWidthS,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.darkColorScheme.primary,
            width: DimensionConstants.borderWidthS + 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.textFieldBorderRadius,
          ),
          borderSide: BorderSide(
            color: AppColors.darkColorScheme.error,
            width: DimensionConstants.borderWidthS,
          ),
        ),
        prefixIconColor: AppColors.darkColorScheme.outlineVariant,
        suffixIconColor: AppColors.darkColorScheme.outlineVariant,
        contentPadding: EdgeInsets.symmetric(
          horizontal: DimensionConstants.paddingM,
          vertical: DimensionConstants.paddingMS,
        ),
        labelStyle: AppTextStyles.body2.copyWith(
          color: AppColors.darkColorScheme.onSurface.withValues(alpha: 0.3),
        ),
        hintStyle: AppTextStyles.body2.copyWith(
          color: AppColors.darkColorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),

      // Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(
            color: AppColors.darkColorScheme.outline,
            width: DimensionConstants.borderWidthS,
          ),
        checkColor: WidgetStateProperty.all(AppColors.darkColorScheme.onPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusXS),
        ),
      ),

      

      // Text Theme
      textTheme: AppTextStyles.textTheme.copyWith(
        bodyLarge: AppTextStyles.body1.copyWith(
          color: AppColors.darkColorScheme.onBackground,
        ),
        bodyMedium: AppTextStyles.body2.copyWith(
          color: AppColors.darkColorScheme.onBackground,
        ),
        bodySmall: AppTextStyles.caption.copyWith(
          color: AppColors.darkColorScheme.onBackground.withValues(alpha: 0.7),
        ),
        titleLarge: AppTextStyles.h1.copyWith(
          color: AppColors.darkColorScheme.onBackground,
        ),
        titleMedium: AppTextStyles.h2.copyWith(
          color: AppColors.darkColorScheme.onBackground,
        ),
        titleSmall: AppTextStyles.h3.copyWith(
          color: AppColors.darkColorScheme.onBackground,
        ),
      ),

      // Icon Theme
      iconTheme: IconThemeData(
        color: AppColors.darkColorScheme.onSurface,
        size: DimensionConstants.iconSizeM,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.darkColorScheme.outline.withValues(alpha: 0.2),
        thickness: DimensionConstants.dividerThickness,
        space: DimensionConstants.dividerHeight,
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.darkColorScheme.primary,
        foregroundColor: AppColors.darkColorScheme.onPrimary,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
        ),
      ),

      // Snackbar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkColorScheme.surface,
        contentTextStyle: AppTextStyles.body2.copyWith(
          color: AppColors.darkColorScheme.onSurface,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            DimensionConstants.snackbarRadius,
          ),
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.darkColorScheme.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.dialogRadius),
        ),
        titleTextStyle: AppTextStyles.h2.copyWith(
          color: AppColors.darkColorScheme.onSurface,
        ),
        contentTextStyle: AppTextStyles.body2.copyWith(
          color: AppColors.darkColorScheme.onSurface,
        ),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.darkColorScheme.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(DimensionConstants.bottomSheetRadius),
          ),
        ),
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.darkColorScheme.primary,
        linearTrackColor: AppColors.darkColorScheme.outline.withValues(
          alpha: 0.2,
        ),
        circularTrackColor: AppColors.darkColorScheme.outline.withValues(
          alpha: 0.2,
        ),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.darkColorScheme.surface,
        selectedColor: AppColors.darkColorScheme.primary,
        disabledColor: AppColors.darkColorScheme.outline.withValues(alpha: 0.2),
        labelStyle: AppTextStyles.caption,
        padding: EdgeInsets.symmetric(
          horizontal: DimensionConstants.paddingS,
          vertical: DimensionConstants.paddingXS,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
        ),
      ),
    );
  }
}