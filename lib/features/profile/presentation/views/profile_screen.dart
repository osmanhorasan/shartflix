import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/features/profile/presentation/widgets/favorite_list_widget.dart';
import 'package:shartflix/features/profile/presentation/widgets/profile_card_widget.dart';
import 'package:shartflix/shared/widgets/app_bar_custom.dart';
import 'package:shartflix/shared/widgets/layout_screen.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';
import 'package:shartflix/shared/widgets/language_switcher_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutScreen(
      appBarType: AppBarType.actions,
      currentIndex: 1,
      showBottomNavigationBar: true,
      showAppBar: true,
      title: LocalizationHelper.getProfile(context),
      actions: [
        const LanguageToggleButton(),
      ],
      child: (authState, authViewModel) {
        final user = authState.user?.data;
        if (user == null) {
          return SizedBox.shrink();
        }
        return  Column(
            children: [
              ProfileCardWidget(user: user , authViewModel: authViewModel,),
              SizedBox(height: DimensionConstants.paddingM),
              Divider(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                thickness: DimensionConstants.dividerThickness,
              ),
              SizedBox(height: DimensionConstants.paddingM),
              LocalizedResponsiveText(
                LocalizationHelper.getFavorites,
                style: AppTextStyles.h5,
                textAlign: TextAlign.start,
              ),
              SizedBox(height: DimensionConstants.paddingM),
              Expanded(child: FavoriteListWidget(),)
            ],
          );
        
      },
    );
  }
}
