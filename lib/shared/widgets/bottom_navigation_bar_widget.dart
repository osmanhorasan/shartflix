import 'package:flutter/material.dart';
import 'package:shartflix/config/routes/navigation_helper.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/sprite_icon.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  const BottomNavigationBarWidget({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final int activeIndex = currentIndex;
    return Container(
      height: 100,
      padding: EdgeInsets.only(
        left: DimensionConstants.paddingL,
        right: DimensionConstants.paddingL,
      ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow,
            blurRadius: 10,
            offset: Offset(0, -10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ButtonCustom(
            gradient: activeIndex == 0
                ? AppColors.activeButtonGradientRadial(context)
                : null,
            width: DimensionConstants.w(context, 0.4),
            height: DimensionConstants.bottomNavButtonHeight,
            type:activeIndex == 0 ? ElevatedButtonType.elevated : ElevatedButtonType.custom,
            borderRadius: DimensionConstants.radiusXXL,
            prefixIcon: SpriteIcon(
              spritePath: AssetConstants.iconSprite,
              iconIndex: AssetConstants.homeFillIconIndex,
              spacing: 20,
            ),
            onPressed: () {
              NavigationHelper.navigateToHome(context);
            },
            child: LocalizedResponsiveText(LocalizationHelper.getHome),
          ),
          ButtonCustom(
            gradient: activeIndex == 1
                ? AppColors.activeButtonGradientRadial(context)
                : null,
            width: DimensionConstants.w(context, 0.4),
            height: DimensionConstants.bottomNavButtonHeight,
            type:activeIndex == 1 ? ElevatedButtonType.elevated : ElevatedButtonType.custom,
            borderRadius: DimensionConstants.radiusXXL,
            prefixIcon: SpriteIcon(
              spritePath: AssetConstants.iconSprite,
              iconIndex: AssetConstants.userFillIconIndex,
              spacing: 20,
            ),
            onPressed: () {
              NavigationHelper.navigateToProfile(context);
            },
            child: LocalizedResponsiveText(LocalizationHelper.getProfile),
          ),
        ],
      ),
    );
  }
}
