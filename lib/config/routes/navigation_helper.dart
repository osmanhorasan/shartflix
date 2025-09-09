import 'package:flutter/material.dart';
import 'route_names.dart';

class NavigationHelper {
  static void navigateToLogin(
    BuildContext context,
  ) {
    Navigator.pushReplacementNamed(
      context,
      RouteNames.login,
    );
  }

  static void navigateToRegister(
    BuildContext context,
  ) {
    Navigator.pushNamed(
      context,
      RouteNames.register,
    );
  }

  static void navigateToUploadPhoto(
    BuildContext context,
  ) {
    Navigator.pushNamed(
      context,
      RouteNames.uploadPhoto,
    );
  }

  static void goBack(
    BuildContext context,
  ) {
    Navigator.pop(context);
  }

  static void navigateToHome(
    BuildContext context,
  ) {
    Navigator.pushReplacementNamed(
      context,
      RouteNames.home,
    );
  }

  static void navigateToProfile(
    BuildContext context,
  ) {
    Navigator.pushNamed(
      context,
      RouteNames.profile,
    );
  }




  
}
