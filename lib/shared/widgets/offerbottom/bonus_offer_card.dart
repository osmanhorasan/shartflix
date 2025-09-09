import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:flutter_inner_shadow/flutter_inner_shadow.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class BonusOfferCard extends StatelessWidget {
  const BonusOfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(DimensionConstants.paddingM),
      width: DimensionConstants.w(context, 1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensionConstants.bottomSheetRadius),
        gradient: AppColors.offerBonusGradient(context),
        border: Border.all(
          color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.2),
          width: DimensionConstants.borderWidthS,
        ),
      ),
      child: Column(
        children: [
          LocalizedResponsiveText(LocalizationHelper.getBonusesYouWillReceive, style: AppTextStyles.h6),
          SizedBox(height: DimensionConstants.paddingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _buildBonusOfferCardItem(
                  context,
                  "bonus_0.png",
                  "Premium Hesap",
                ),
              ),
              Expanded(
                child: _buildBonusOfferCardItem(
                  context,
                  "bonus_1.png",
                  "Daha Fazla Eşleşme",
                ),
              ),
              Expanded(
                child: _buildBonusOfferCardItem(
                  context,
                  "bonus_2.png",
                  "Öne Çıkarma",
                ),
              ),
              Expanded(
                child: _buildBonusOfferCardItem(
                  context,
                  "bonus_3.png",
                  "Daha Fazla Beğeni",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBonusOfferCardItem(
    BuildContext context,
    String imagePath,
    String text,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: DimensionConstants.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InnerShadow(
            shadows: [
              Shadow(
                color: Theme.of(context).colorScheme.onPrimary,
                blurRadius: 8.33,
                offset: Offset(0, 0),
              ),
            ],
            child: Container(
              width: DimensionConstants.w(context, 0.20),
              height: DimensionConstants.h(context, 1),
              constraints: BoxConstraints(maxWidth: 56, maxHeight: 56),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.brightness == Brightness.dark
                    ? Theme.of(context).colorScheme.surfaceTint
                    : Theme.of(context).colorScheme.inversePrimary,
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/offer_bottom_sheet/$imagePath',
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: DimensionConstants.paddingM),
          ResponsiveText(text, style: AppTextStyles.body3, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
