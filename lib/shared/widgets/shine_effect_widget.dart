import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';

class ShineEffectWidget extends StatelessWidget {
  const ShineEffectWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            width: DimensionConstants.w(context, 1),
            height: DimensionConstants.h(context, 0.2),
            decoration: BoxDecoration(
              gradient: AppColors.shineEffectGradient(context),
            ),
          ),
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 50.6,
              sigmaY: 50.6,
            ),
            child: const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}