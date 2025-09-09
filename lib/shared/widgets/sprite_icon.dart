import 'package:flutter/material.dart';

class SpriteIcon extends StatelessWidget {
  final String spritePath;
  final int iconIndex;
  final double width;
  final double height;
  final Color? color;
  final int iconsPerRow;
  final double iconSize;
  final double spacing; // Icon'lar arası boşluk
  final Color? backgroundColor;
  
  const SpriteIcon({
    super.key,
    required this.spritePath,
    required this.iconIndex,
    this.width = 24,
    this.height = 24,
    this.color,
    this.iconsPerRow = 15, // Sprite'da her satırda kaç icon var
    this.iconSize = 24, // Her icon'un boyutu
    this.spacing = 20, // Icon'lar arası boşluk (varsayılan 0)
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    // Sprite'ın toplam boyutunu hesapla
    final totalWidth = iconsPerRow * (iconSize + spacing);
    final totalHeight = iconSize; // Tek satır varsayımı

    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: OverflowBox(
          maxWidth: iconSize,
          maxHeight: iconSize,
          child: Image.asset(
            spritePath,
            width: totalWidth,
            height: totalHeight,
            fit: BoxFit.none,
            alignment: _getIconAlignment(),
            color: backgroundColor,
          ),
        ),
      ),
    );
  }

  Alignment _getIconAlignment() {
    final row = iconIndex ~/ iconsPerRow;
    final col = iconIndex % iconsPerRow;

    // Index 0 her zaman (-1, -1) konumundan başlamalı
    // Sprite'ın sol üst köşesinden başlayacak şekilde ayarla
    // Her icon için 2.0 / (iconsPerRow - 1) kadar kaydır
    final x = -1.0 + (col * (spacing / 10) / (iconsPerRow - 1));
    final y = -1.0 + (row * (spacing / 10) / (iconsPerRow - 1));

    print('x: $x, y: $y');

    return Alignment(x, y);
  }
}
