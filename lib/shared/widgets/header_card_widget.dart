import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';

class HeaderCardWidget extends StatelessWidget {
  const HeaderCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        width: DimensionConstants.w(context, 1),
         constraints: BoxConstraints(maxWidth: 354),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _AnimatedDrop(
              endOffsetY: 0,
              child: Container(
                constraints: BoxConstraints(maxWidth: 72),
                child: Image.asset(
                  "${AssetConstants.headerCardPath}/header_card_0.png",
                ),
              ),
            ),
            _AnimatedDrop(
              endOffsetY: -20,
              child: Container(
                constraints: BoxConstraints(maxWidth: 72),
                child: Image.asset(
                  "${AssetConstants.headerCardPath}/header_card_1.png",
                ),
              ),
            ),
            _AnimatedDrop(
              endOffsetY: -20,
              child: Container(
                constraints: BoxConstraints(maxWidth: 72),
                child: Image.asset(
                  "${AssetConstants.headerCardPath}/header_card_3.png",
                ),
              ),
            ),
            _AnimatedDrop(
              endOffsetY: 0,
              child: Container(
                constraints: BoxConstraints(maxWidth: 72),
                child: Image.asset(
                  "${AssetConstants.headerCardPath}/header_card_2.png",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedDrop extends StatelessWidget {
  final double endOffsetY;
  final Widget child;

  const _AnimatedDrop({
    required this.endOffsetY,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: -80, end: endOffsetY),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, value),
          child: child,
        );
      },
      child: child,
    );
  }
}
