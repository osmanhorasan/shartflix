import 'package:flutter/material.dart';
import 'package:shartflix/config/routes/navigation_helper.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/features/auth/data/model/user_model.dart';
import 'package:shartflix/features/auth/presentation/providers/auth_viewmodel.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class ProfileCardWidget extends StatelessWidget {
  const ProfileCardWidget({
    super.key,
    required this.user,
    required this.authViewModel,
  });
  final AuthViewModel authViewModel;
  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      tileColor: Theme.of(context).colorScheme.surface,
      title: ResponsiveText(user.name, style: AppTextStyles.profileName),
      subtitle: ResponsiveText(
        'ID: ${user.id.substring(0, 5)}',
        style: AppTextStyles.profileEmail.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),
      leading: InkWell(
        onTap: () async {
          await authViewModel.logout();
          if (context.mounted) {
            NavigationHelper.navigateToLogin(context);
          }
        },
        child: CircleAvatar(
          radius: DimensionConstants.avatarSizeS,
          backgroundColor: Theme.of(context).colorScheme.surface,
          backgroundImage: Image.network(
            user.photoUrl,
            fit: BoxFit.fill,
            width: DimensionConstants.avatarSizeS,
            height: DimensionConstants.avatarSizeS,
          ).image,
          
        ),
      ),
      trailing: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusS),
          color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.1),
        ),
        width: 132,
        height: 36,
        child: ButtonCustom(
          width: 132,
          height: 36,
          borderRadius: DimensionConstants.radiusS,
          type: ElevatedButtonType.text,
          onPressed: () {
            NavigationHelper.navigateToUploadPhoto(context);
          },
          child: LocalizedResponsiveText(LocalizationHelper.getAddPhoto, style: AppTextStyles.body2),
        ),
      ),
    );
  }
}
