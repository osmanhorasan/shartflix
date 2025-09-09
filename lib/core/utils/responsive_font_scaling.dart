import 'package:flutter/material.dart';

class ResponsiveFontScaling {
  // Ekran boyutlarına göre font scaling faktörleri
  static const double _baseWidth = 375.0; // iPhone X genişliği (referans)
  static const double _baseHeight = 812.0; // iPhone X yüksekliği (referans)
  
  // Minimum ve maksimum scaling faktörleri
  static const double _minScaleFactor = 0.8;
  static const double _maxScaleFactor = 1.3;
  
  // Ekran boyut kategorileri
  static const double _smallScreenMaxWidth = 360.0;
  static const double _mediumScreenMaxWidth = 414.0;
  static const double _largeScreenMinWidth = 768.0;
  
  /// Ekran genişliğine göre font scaling faktörü hesaplar
  static double getWidthScaleFactor(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Çok küçük ekranlar için minimum scaling
    if (screenWidth <= _smallScreenMaxWidth) {
      return _minScaleFactor;
    }
    
    // Çok büyük ekranlar için maksimum scaling
    if (screenWidth >= _largeScreenMinWidth) {
      return _maxScaleFactor;
    }
    
    // Orta boyutlu ekranlar için orantılı scaling
    final scaleFactor = screenWidth / _baseWidth;
    return scaleFactor.clamp(_minScaleFactor, _maxScaleFactor);
  }
  
  /// Ekran yüksekliğine göre font scaling faktörü hesaplar
  static double getHeightScaleFactor(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    // Çok küçük ekranlar için minimum scaling
    if (screenHeight <= 600) {
      return _minScaleFactor;
    }
    
    // Çok büyük ekranlar için maksimum scaling
    if (screenHeight >= 1000) {
      return _maxScaleFactor;
    }
    
    // Orta boyutlu ekranlar için orantılı scaling
    final scaleFactor = screenHeight / _baseHeight;
    return scaleFactor.clamp(_minScaleFactor, _maxScaleFactor);
  }
  
  /// Genel scaling faktörü hesaplar (genişlik ve yüksekliğin ortalaması)
  static double getScaleFactor(BuildContext context) {
    final widthFactor = getWidthScaleFactor(context);
    final heightFactor = getHeightScaleFactor(context);
    
    // Genişlik faktörünü daha ağırlıklı al (çünkü genellikle daha önemli)
    return (widthFactor * 0.7 + heightFactor * 0.3);
  }
  
  /// Font boyutunu ekran boyutuna göre ölçekler
  static double scaleFontSize(BuildContext context, double baseFontSize) {
    final scaleFactor = getScaleFactor(context);
    return baseFontSize * scaleFactor;
  }
  
  /// Ekran boyut kategorisini döndürür
  static ScreenSize getScreenSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    
    if (width <= _smallScreenMaxWidth) {
      return ScreenSize.small;
    } else if (width <= _mediumScreenMaxWidth) {
      return ScreenSize.medium;
    } else if (width < _largeScreenMinWidth) {
      return ScreenSize.large;
    } else {
      return ScreenSize.extraLarge;
    }
  }
  
  /// Ekran boyutuna göre özel scaling faktörleri
  static double getCustomScaleFactor(BuildContext context, {
    double? smallScreenFactor,
    double? mediumScreenFactor,
    double? largeScreenFactor,
    double? extraLargeScreenFactor,
  }) {
    final screenSize = getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.small:
        return smallScreenFactor ?? _minScaleFactor;
      case ScreenSize.medium:
        return mediumScreenFactor ?? 1.0;
      case ScreenSize.large:
        return largeScreenFactor ?? 1.1;
      case ScreenSize.extraLarge:
        return extraLargeScreenFactor ?? _maxScaleFactor;
    }
  }
}

enum ScreenSize {
  small,
  medium,
  large,
  extraLarge,
}

/// Responsive font boyutları için extension
extension ResponsiveFontSize on double {
  double responsive(BuildContext context) {
    return ResponsiveFontScaling.scaleFontSize(context, this);
  }
}
