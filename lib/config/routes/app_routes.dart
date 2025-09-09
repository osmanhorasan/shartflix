import 'package:flutter/material.dart';
import 'package:shartflix/features/auth/presentation/views/login_screen.dart';
import 'package:shartflix/features/auth/presentation/views/register_screen.dart';
import 'package:shartflix/features/home/presentation/views/home_screen.dart';
import 'package:shartflix/features/profile/presentation/views/profile_screen.dart';
import 'package:shartflix/features/profile/presentation/views/upload_photo_screen.dart';
import 'package:shartflix/features/splash/presentation/views/splash_screen.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

import 'route_names.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case RouteNames.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case RouteNames.uploadPhoto:
        return MaterialPageRoute(builder: (_) => const UploadPhotoScreen());
      case RouteNames.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case RouteNames.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: LocalizedResponsiveText(LocalizationHelper.getPageNotFound))),
        );
    }
  }
}
