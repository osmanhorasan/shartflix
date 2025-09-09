import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/utils/auth_utils.dart';
import 'package:shartflix/features/auth/presentation/providers/providers.dart';
import 'package:shartflix/shared/widgets/logo_widget.dart';
import 'package:shartflix/shared/widgets/shine_effect_widget.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();



}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    AuthUtils.checkAuthAndNavigate(context, ref.read(authViewModelProvider.notifier));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.defaultGradient(context)),
        child: Stack(
          children: [
            ShineEffectWidget(),
            // Logo ortada
            Center(child: LogoWidget(isLoading: true, isText: true)),
          ],
        ),
      ),
    );
  }
}
