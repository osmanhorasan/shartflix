import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/config/routes/navigation_helper.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/core/utils/auth_utils.dart';
import 'package:shartflix/features/auth/presentation/providers/auth_viewmodel.dart';
import 'package:shartflix/features/auth/presentation/providers/providers.dart';
import 'package:shartflix/features/auth/presentation/widgets/social_auth_widget.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/sprite_icon.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class LoginFormWidget extends ConsumerStatefulWidget {
  const LoginFormWidget({super.key});

  @override
  ConsumerState<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends ConsumerState<LoginFormWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return LocalizationHelper.getEmailRequired(context);
    }
    final String email = value.trim();
    const String pattern =
        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$";
    final RegExp regex = RegExp(pattern);
    if (!regex.hasMatch(email)) {
      return LocalizationHelper.getValidEmailRequired(context);
    }
    return null;
  }

  String? _validatePassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) {
      return LocalizationHelper.getPasswordRequired(context);
    }
    if (value.length < 6) {
      return LocalizationHelper.getPasswordMinLength(context);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authViewModelProvider);
    final vm = ref.read(authViewModelProvider.notifier);

    // Auth durumunu dinle ve başarılı kayıt sonrası yönlendir
    ref.listen<AuthState>(authViewModelProvider, (previous, next) {
      if (next.isAuthenticated && !previous!.isAuthenticated) {
        AuthUtils.checkAuthAndNavigate(
          context,
          ref.read(authViewModelProvider.notifier),
        );
      }
    });
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: LocalizationHelper.getEmail(context),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SpriteIcon(
                  spritePath: AssetConstants.iconSprite,
                  iconIndex: AssetConstants.emailIconIndex,
                  width: 20,
                  height: 20,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
            ),
            validator: (value) => _validateEmail(value, context),
          ),
          SizedBox(height: DimensionConstants.paddingM),
          TextFormField(
            controller: _passwordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: LocalizationHelper.getPassword(context),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SpriteIcon(
                  spritePath: AssetConstants.iconSprite,
                  iconIndex: AssetConstants.lockIconIndex,
                  width: 20,
                  height: 20,
                ),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SpriteIcon(
                  spritePath: AssetConstants.iconSprite,
                  iconIndex: AssetConstants.eyeIconIndex,
                  width: 20,
                  height: 20,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
            ),
            validator: (value) => _validatePassword(value, context),
          ),
          SizedBox(height: DimensionConstants.paddingS),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              LocalizedResponsiveText(
                textAlign: TextAlign.end,
                LocalizationHelper.getForgotPassword,
                style: AppTextStyles.body1,
              ),
            ],
          ),
          SizedBox(height: DimensionConstants.paddingM),
          ButtonCustom(
            isLoading: state.isLoading,
            isDisabled: state.isLoading,
            onPressed: () {
              final bool isValid = _formKey.currentState?.validate() ?? false;
              if (!isValid) return;
              // Submit logic burada uygulanabilir
              vm.login(_emailController.text, _passwordController.text);
            },
            child: LocalizedResponsiveText(LocalizationHelper.getLogin),
          ),

          SizedBox(height: DimensionConstants.paddingL),
          const SocialAuthWidget(),
          // Sign Up Prompt
          SizedBox(height: DimensionConstants.paddingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LocalizedResponsiveText(
                LocalizationHelper.getDontHaveAccount,
                style: AppTextStyles.body2.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSecondary.withValues(alpha: 0.5),
                ),
              ),
              SizedBox(width: DimensionConstants.paddingS),
              TextButton(
                onPressed: () {
                  NavigationHelper.navigateToRegister(context);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: LocalizedResponsiveText(
                  LocalizationHelper.getSignUp,
                  style: AppTextStyles.body2.copyWith(
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: DimensionConstants.paddingL),
          if (state.error != null)
            LocalizedResponsiveText((context) => state.error!, style: const TextStyle(color: AppColors.error)),
        ],
      ),
    );
  }
}
