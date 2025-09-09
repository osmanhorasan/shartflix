import 'package:flutter/material.dart';
import 'package:flutter_inner_shadow/flutter_inner_shadow.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class JetonOfferCard extends StatelessWidget {
  final String bonusPercentage;
  final String oldAmount;
  final String newAmount;
  final String currency;
  final String price;
  final String period;
  final VoidCallback? onTap;
  final Gradient? gradient;
  final Color? badgeColor;

  const JetonOfferCard({
    super.key,
    this.bonusPercentage = "+10%",
    this.oldAmount = "200",
    this.newAmount = "300",
    this.currency = "Jeton",
    this.price = "₺99,99",
    this.period = "Başına haftalık",
    this.onTap,
    this.gradient,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        InnerShadow(
          shadows: [
            Shadow(
              color: Theme.of(
                context,
              ).colorScheme.onPrimary.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: Offset(4, 4),
            ),
          ],
          child: Container(
            width: DimensionConstants.w(context, 0.85),
            padding: EdgeInsets.all(DimensionConstants.paddingL),
            decoration: BoxDecoration(
              gradient: gradient ?? AppColors.jetonOfferCardGradient(context),
              borderRadius: BorderRadius.circular(DimensionConstants.radiusL),
              border: Border.all(
                width: DimensionConstants.borderWidthS,
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: DimensionConstants.paddingXL),
                // Jeton Amount Section
                _buildJetonSection(context),

                SizedBox(height: DimensionConstants.paddingM),

                // Separator Line
                Container(
                  height: 1,
                  width: double.infinity,
                  color: Theme.of(
                    context,
                  ).colorScheme.onPrimary.withValues(alpha: 0.3),
                ),

                SizedBox(height: DimensionConstants.paddingM),

                // Price Section
                _buildPriceSection(context),
              ],
            ),
          ),
        ),
        Positioned(
          top: -15,
          child: // Bonus Badge
          _buildBonusBadge(
            context,
          ),
        ),
      ],
    );
  }

  Widget _buildBonusBadge(BuildContext context) {
    return InnerShadow(
      shadows: [
        Shadow(
          color: Theme.of(context).colorScheme.onPrimary,
          blurRadius: 8.33,
          offset: Offset(0, 0),
        ),
      ],
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: DimensionConstants.paddingL,
          vertical: DimensionConstants.paddingS,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusXXL),
          color: badgeColor ?? Theme.of(context).colorScheme.surfaceTint,
        ),
        child: ResponsiveText(
          bonusPercentage,
          style: AppTextStyles.button.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildJetonSection(BuildContext context) {
    return Column(
      children: [
        // Old amount (smaller, greyish)
        ResponsiveText(
          oldAmount,
          style: AppTextStyles.body1.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.8),
            decoration: TextDecoration.lineThrough,
          ),
        ),
        SizedBox(height: DimensionConstants.paddingXS),

        // New amount (large, bold, white)
        ResponsiveText(newAmount, style: AppTextStyles.h4),
        SizedBox(height: DimensionConstants.paddingXS),

        // Currency text
        LocalizedResponsiveText(
          LocalizationHelper.getJeton,
          style: AppTextStyles.body1.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSection(BuildContext context) {
    return Column(
      children: [
        // Price
        ResponsiveText(price, style: AppTextStyles.h6),
        SizedBox(height: DimensionConstants.paddingXS),

        // Period text
        LocalizedResponsiveText(
          LocalizationHelper.getWeekly,
          style: AppTextStyles.body3.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}
