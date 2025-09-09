import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/sprite_icon.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';
import 'package:shartflix/shared/widgets/language_switcher_widget.dart';
import 'package:shartflix/shared/widgets/theme_toggle_button.dart';

enum AppBarType { normal, back, actions }

class AppBarCustom extends StatefulWidget implements PreferredSizeWidget {
  const AppBarCustom({
    super.key,
    required this.title,
    required this.onPressed,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.type = AppBarType.normal,
  });

  final String title;
  final VoidCallback onPressed;
  final Widget? leading;
  final Widget? actions;
  final bool centerTitle;
  final AppBarType type;

  @override
  State<AppBarCustom> createState() => _AppBarCustomState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarCustomState extends State<AppBarCustom> {
  @override
  Widget build(BuildContext context) {
    switch (widget.type) {
      case AppBarType.normal:
        return ResponsiveText(widget.title, style: AppTextStyles.h4);
      case AppBarType.back:
        return ListTile(
          contentPadding: EdgeInsets.zero,
          title: ResponsiveText(widget.title, style: AppTextStyles.h4),
          leading: ButtonCustom(
            borderRadius: DimensionConstants.radiusL,
            type: ElevatedButtonType.custom,
            height: 44,
            width: 44,
            onPressed: widget.onPressed,
            child: SpriteIcon(
              spritePath: AssetConstants.iconSprite,
              iconIndex: AssetConstants.leftArrowIconIndex,
              spacing: 20,
            ),
          ),
          trailing: widget.actions,
        );
      case AppBarType.actions:
        return ListTile(
          contentPadding: EdgeInsets.zero,
          title: ResponsiveText(widget.title , style: AppTextStyles.h4),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LanguageToggleButton(),
              SizedBox(width: 8),
              const ThemeToggleButton(),
              SizedBox(width: 8),
              ButtonCustom(
                gradient: AppColors.activeGradient(context),
                prefixIcon: SpriteIcon(
                  spritePath: AssetConstants.iconSprite,
                  iconIndex: AssetConstants.shieldIconIndex,
                  spacing: 20,
                ),
                borderRadius: DimensionConstants.radiusXXL,
                type: ElevatedButtonType.elevated,
                height: 36,
                width: 130,
                onPressed: widget.onPressed,
                child: LocalizedResponsiveText(LocalizationHelper.getLimitedOffer , style: AppTextStyles.button),
              ),
            ],
          ),
        );
    }
  }
}
