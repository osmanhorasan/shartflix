import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key, this.isText = false, this.isLoading = false});

  final bool isText;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(DimensionConstants.paddingXXS),
          decoration: BoxDecoration(
            gradient: AppColors.borderGradient(context),
            borderRadius: BorderRadius.circular(DimensionConstants.radiusXL),
          ),
          child: Container(
            width: DimensionConstants.w(context, 1),
            height: DimensionConstants.h(context, 1),
            constraints: BoxConstraints(maxWidth: 78, maxHeight: 78),
            padding: EdgeInsets.all(DimensionConstants.paddingL),
            decoration: BoxDecoration(
              gradient: AppColors.logoGradient(context),
              borderRadius: BorderRadius.circular(DimensionConstants.radiusXL),
            ),
            child: Image.asset(AssetConstants.appLogo, fit: BoxFit.contain),
          ),
        ),
        isText
            ? SizedBox(height: DimensionConstants.paddingM)
            : SizedBox.shrink(),
        isText
            ? ResponsiveText(AppConstants.appName, style: AppTextStyles.h1)
            : SizedBox.shrink(),
        isLoading
            ? SizedBox(height: DimensionConstants.paddingM)
            : SizedBox.shrink(),
        isLoading ? CircularProgressIndicator() : SizedBox.shrink(),
      ],
    );
  }
}
