import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/features/auth/presentation/widgets/register_form_widget.dart';
import 'package:shartflix/shared/widgets/logo_widget.dart';
import 'package:shartflix/shared/widgets/shine_effect_widget.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';
import 'package:shartflix/shared/widgets/language_switcher_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            alignment: Alignment.center,
            width: DimensionConstants.w(context, 1),
            height: DimensionConstants.h(context, 1),

            decoration: BoxDecoration(
              gradient: AppColors.defaultGradient(context),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                ShineEffectWidget(),
                // Logo ortada
                Container(
                  alignment: Alignment.center,
                  constraints: BoxConstraints(maxWidth: 354),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        LogoWidget(),
                        SizedBox(height: DimensionConstants.paddingM),
                        LocalizedResponsiveText(
                          LocalizationHelper.getCreateAccount,
                          style: AppTextStyles.h1,
                        ),
                        SizedBox(height: DimensionConstants.paddingM),
                        LocalizedResponsiveText(
                          LocalizationHelper.getEnterCredentialsToRegister,
                          style: AppTextStyles.subtitle2.copyWith(
                            color: Theme.of(
                              context,
                            ).colorScheme.onPrimary.withValues(alpha: 0.7),
                          ),
                        ),
                        SizedBox(height: DimensionConstants.paddingXL),
                        RegisterFormWidget(),                        
                      ],
                    ),
                  ),
                ),
                Positioned(top: 10, right: 10, child: const LanguageToggleButton()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
