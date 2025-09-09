import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/shared/widgets/offerbottom/jeton_offer_card.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class JetonOfferWidget extends StatelessWidget {
  const JetonOfferWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LocalizedResponsiveText(
          LocalizationHelper.getSelectJetonPackage,
          style: AppTextStyles.h6,
        ),
        SizedBox(height: DimensionConstants.paddingL),
        Row(
          children: [
            Expanded(child: const JetonOfferCard()),
            SizedBox(width: DimensionConstants.paddingS),
            Expanded(
              child: JetonOfferCard(
                bonusPercentage: "+70%",
                price: "₺799,99",
                newAmount: "3.375",
                oldAmount: "2000",
                gradient: AppColors.jetonOfferBadgeGradientSecondary(context),
                badgeColor: Theme.of(context).colorScheme.secondary,
              ),
            ),
            SizedBox(width: DimensionConstants.paddingS),
            Expanded(
              child: JetonOfferCard(
                bonusPercentage: "+35%",
                price: "₺399,99",
                newAmount: "1.350",
                oldAmount: "1000",
              ),
            ),
          ],
        ),
      ],
    );
  }
}
