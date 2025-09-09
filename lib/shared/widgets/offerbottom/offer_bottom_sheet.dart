import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/offerbottom/bonus_offer_card.dart';
import 'package:shartflix/shared/widgets/offerbottom/jeton_offer_widget.dart';
import 'package:shartflix/shared/widgets/sprite_icon.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';
import 'package:shartflix/shared/widgets/language_switcher_widget.dart';

class OfferBottomSheet extends StatefulWidget {
  final VoidCallback onPressed;
  const OfferBottomSheet({super.key, required this.onPressed});

  @override
  State<OfferBottomSheet> createState() => _OfferBottomSheetState();
}

class _OfferBottomSheetState extends State<OfferBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: DimensionConstants.paddingL),
      height: DimensionConstants.h(context, 0.80),
      decoration: BoxDecoration(
        gradient: AppColors.defaultGradient(context),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(DimensionConstants.bottomSheetRadius),
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            top: -50,
            child: Container(
              width: DimensionConstants.w(context, 1),
              height: DimensionConstants.h(context, 0.2),
              decoration: BoxDecoration(
                gradient: AppColors.shineEffectGradient(context),
              ),
            ),
          ),
         

          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: DimensionConstants.paddingXXL),
                LocalizedResponsiveText(LocalizationHelper.getLimitedOffer, style: AppTextStyles.h3),
                LocalizedResponsiveText(
                  LocalizationHelper.getJetonPackageDescription,
                  style: AppTextStyles.body2,
                ),
                SizedBox(height: DimensionConstants.paddingL),
                const BonusOfferCard(),
                SizedBox(height: DimensionConstants.paddingL),
                JetonOfferWidget(),
                SizedBox(height: DimensionConstants.paddingXXL),

                ButtonCustom(
                  onPressed: () {},
                  child: LocalizedResponsiveText(LocalizationHelper.getViewAllJeton),
                ),
                 SizedBox(height: DimensionConstants.paddingXXL),
              ],
            ),
          ),
           Positioned(
            top: 10,
            right: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const LanguageToggleButton(),
                SizedBox(width: 8),
                ButtonCustom(
                  borderRadius: DimensionConstants.radiusXXL,
                  type: ElevatedButtonType.custom,
                  height: 44,
                  width: 44,
                  onPressed: () {
                    Navigator.of(context).pop();                    
                  },
                  border: Border.all(
                    color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.5)
                  ),
                  child: SpriteIcon(
                    spritePath: AssetConstants.iconSprite,
                    iconIndex: AssetConstants.closeIconIndex,
                    spacing: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
