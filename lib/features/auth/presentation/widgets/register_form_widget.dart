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

class RegisterFormWidget extends ConsumerStatefulWidget {
  const RegisterFormWidget({super.key});

  @override
  ConsumerState<RegisterFormWidget> createState() => _RegisterFormWidgetState();
}

class _RegisterFormWidgetState extends ConsumerState<RegisterFormWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordAgainController =
      TextEditingController();
  bool _acceptedTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _passwordAgainController.dispose();
    super.dispose();
  }

  String? _validateName(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) return LocalizationHelper.getNameRequired(context);
    if (value.trim().length < 2) return LocalizationHelper.getValidNameRequired(context);
    return null;
  }

  String? _validateEmail(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) return LocalizationHelper.getEmailRequired(context);
    final String email = value.trim();
    const String pattern =
        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$";
    if (!RegExp(pattern).hasMatch(email)) return LocalizationHelper.getValidEmailRequired(context);
    return null;
  }

  String? _validatePassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return LocalizationHelper.getPasswordRequired(context);
    if (value.length < 6) return LocalizationHelper.getPasswordMinLength(context);
    return null;
  }

  String? _validatePasswordAgain(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return LocalizationHelper.getPasswordAgainRequired(context);
    if (value != _passwordController.text) return LocalizationHelper.getPasswordsDoNotMatch(context);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authViewModelProvider);
    final vm = ref.read(authViewModelProvider.notifier);

    ref.listen<AuthState>(authViewModelProvider, (previous, next) {
      if (next.isAuthenticated &&
          (previous?.isAuthenticated ?? false) == false) {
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
            controller: _nameController,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              labelText: LocalizationHelper.getName(context),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SpriteIcon(
                  spritePath: AssetConstants.iconSprite,
                  iconIndex: AssetConstants.userIconIndex,
                  width: 20,
                  height: 20,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
            ),
            validator: (value) => _validateName(value, context),
          ),
          SizedBox(height: DimensionConstants.paddingM),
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
          SizedBox(height: DimensionConstants.paddingM),
          TextFormField(
            controller: _passwordAgainController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: LocalizationHelper.getPasswordAgain(context),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SpriteIcon(
                  spritePath: AssetConstants.iconSprite,
                  iconIndex: AssetConstants.lockIconIndex,
                  width: 20,
                  height: 20,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
            ),
            validator: (value) => _validatePasswordAgain(value, context),
          ),
          SizedBox(height: DimensionConstants.paddingM),
          // Terms and Conditions
          Row(
            children: [
              Checkbox(
                value: _acceptedTerms,
                onChanged: (value) {
                  setState(() {
                    _acceptedTerms = value ?? false;
                  });
                },
              ),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: AppTextStyles.body2Responsive(context).copyWith(
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                    children: [
                      TextSpan(text: LocalizationHelper.getAcceptTerms(context)),
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: () {},
                          child: LocalizedResponsiveText(
                            LocalizationHelper.getTermsAndConditions,
                            style: AppTextStyles.body3.copyWith(
                              color: Theme.of(context).colorScheme.onSecondary,
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      TextSpan(
                        text: LocalizationHelper.getPleaseReadTerms(context),
                      ),
                    ],
                  ),
                ),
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
              if (!_acceptedTerms) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: LocalizedResponsiveText(LocalizationHelper.getAcceptTermsError)),
                );
                return;
              }
              vm.register({
                'name': _nameController.text.trim(),
                'email': _emailController.text.trim(),
                'password': _passwordController.text,
              });
            },
            child: LocalizedResponsiveText(LocalizationHelper.getRegister),
          ),
          SizedBox(height: DimensionConstants.paddingM),

          if (state.error != null)
            LocalizedResponsiveText((context) => state.error!, style: const TextStyle(color: AppColors.error)),
          SocialAuthWidget(),
          SizedBox(height: DimensionConstants.paddingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LocalizedResponsiveText(
                LocalizationHelper.getHaveAccount,
                style: AppTextStyles.body2.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSecondary.withValues(alpha: 0.5),
                ),
              ),
              SizedBox(width: DimensionConstants.paddingS),
              TextButton(
                onPressed: () {
                  NavigationHelper.navigateToLogin(context);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: LocalizedResponsiveText(
                  LocalizationHelper.getSignIn,
                  style: AppTextStyles.body2.copyWith(
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: DimensionConstants.paddingM),
        ],
      ),
    );
  }
}
