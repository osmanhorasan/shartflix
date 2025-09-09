import 'package:flutter/widgets.dart';
import 'package:shartflix/config/routes/navigation_helper.dart';
import 'package:shartflix/features/auth/presentation/providers/auth_viewmodel.dart';

class AuthUtils {
  static Future<void> checkAuthAndNavigate(
    BuildContext context,
    AuthViewModel authViewModel,
  ) async {
    // İlk bekleme
    await Future.delayed(const Duration(seconds: 1));

    // Auth durumunu kontrol et ve yönlendir
    await _handleAuthNavigation(context, authViewModel);
  }

  static Future<void> _handleAuthNavigation(
    BuildContext context,
    AuthViewModel authViewModel,
  ) async {
    AuthState authState = authViewModel.currentState;

    // İlk kontrol
    if (_isAuthenticated(authState)) {
      NavigationHelper.navigateToHome(context);
      return;
    }

    // Token kontrolü için ek bekleme
    await Future.delayed(const Duration(milliseconds: 500));

    // Güncellenmiş durumu kontrol et
    authState = authViewModel.currentState;
    if (authState.isAuthenticated) {
      NavigationHelper.navigateToHome(context);
    } else {
      NavigationHelper.navigateToLogin(context);
    }
  }

  static bool _isAuthenticated(AuthState authState) {
    return authState.isAuthenticated;
  }
}
