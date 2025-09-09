import 'package:flutter/material.dart';
import '../../core/theme/app_text_styles.dart';

/// Responsive text widget that automatically adjusts font size based on screen size
class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final TextDirection? textDirection;
  final Locale? locale;
  final StrutStyle? strutStyle;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;
  
  // Custom scaling factors for different screen sizes
  final double? smallScreenFactor;
  final double? mediumScreenFactor;
  final double? largeScreenFactor;
  final double? extraLargeScreenFactor;

  const ResponsiveText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.textDirection,
    this.locale,
    this.strutStyle,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
    this.smallScreenFactor,
    this.mediumScreenFactor,
    this.largeScreenFactor,
    this.extraLargeScreenFactor,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle? responsiveStyle;
    
    if (style != null) {
      // If custom scaling factors are provided, use them
      if (smallScreenFactor != null || 
          mediumScreenFactor != null || 
          largeScreenFactor != null || 
          extraLargeScreenFactor != null) {
        responsiveStyle = AppTextStyles.responsiveWithCustomScale(
          context,
          style!,
          smallScreenFactor: smallScreenFactor,
          mediumScreenFactor: mediumScreenFactor,
          largeScreenFactor: largeScreenFactor,
          extraLargeScreenFactor: extraLargeScreenFactor,
        );
      } else {
        // Use default responsive scaling
        responsiveStyle = AppTextStyles.responsive(context, style!);
      }
    }

    return Text(
      text,
      style: responsiveStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      textDirection: textDirection,
      locale: locale,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,
    );
  }
}

/// Predefined responsive text widgets for common use cases
class ResponsiveHeading1 extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveHeading1(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveText(
      text,
      style: AppTextStyles.h1.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class ResponsiveHeading2 extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveHeading2(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveText(
      text,
      style: AppTextStyles.h2.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class ResponsiveHeading3 extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveHeading3(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveText(
      text,
      style: AppTextStyles.h3.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class ResponsiveBodyText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool isBody1;

  const ResponsiveBodyText(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.isBody1 = true,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveText(
      text,
      style: (isBody1 ? AppTextStyles.body1 : AppTextStyles.body2).copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class ResponsiveCaption extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveCaption(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveText(
      text,
      style: AppTextStyles.caption.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class ResponsiveButtonText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final bool isLarge;

  const ResponsiveButtonText(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveText(
      text,
      style: (isLarge ? AppTextStyles.buttonLarge : AppTextStyles.button).copyWith(color: color),
      textAlign: textAlign,
    );
  }
}

/// Extension for easy responsive text usage
extension ResponsiveTextExtension on String {
  Widget responsiveText(
    BuildContext context, {
    TextStyle? style,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return ResponsiveText(
      this,
      style: style?.copyWith(color: color) ?? TextStyle(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// Localized responsive text widget
class LocalizedResponsiveText extends StatelessWidget {
  final String Function(BuildContext) textBuilder;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final TextDirection? textDirection;
  final Locale? locale;
  final StrutStyle? strutStyle;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;
  
  // Custom scaling factors for different screen sizes
  final double? smallScreenFactor;
  final double? mediumScreenFactor;
  final double? largeScreenFactor;
  final double? extraLargeScreenFactor;

  const LocalizedResponsiveText(
    this.textBuilder, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.textDirection,
    this.locale,
    this.strutStyle,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
    this.smallScreenFactor,
    this.mediumScreenFactor,
    this.largeScreenFactor,
    this.extraLargeScreenFactor,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveText(
      textBuilder(context),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      textDirection: textDirection,
      locale: locale,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,
      smallScreenFactor: smallScreenFactor,
      mediumScreenFactor: mediumScreenFactor,
      largeScreenFactor: largeScreenFactor,
      extraLargeScreenFactor: extraLargeScreenFactor,
    );
  }
}
