import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/core/storage/token_storage.dart';
import 'package:shartflix/features/auth/domain/entities/user_entity.dart';
import 'package:shartflix/features/auth/data/model/user_model.dart';
import 'package:shartflix/features/auth/domain/usecases/login_usecase.dart';
import 'package:shartflix/features/auth/domain/usecases/register_usecase.dart';
import 'package:shartflix/features/auth/domain/usecases/user_usecase.dart';
import 'package:shartflix/features/profile/presentation/providers/providers.dart';

class AuthState {
  final bool isLoading;
  final UserEntity? user;
  final String? error;
  final bool isAuthenticated;

  const AuthState({
    this.isLoading = false,
    this.user,
    this.error,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    bool? isLoading,
    UserEntity? user,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AuthViewModel extends StateNotifier<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final TokenStorage tokenStorage;
  final UserUsecase userUseCase;
  final Ref ref;

  AuthViewModel(
    this.loginUseCase,
    this.registerUseCase,
    this.tokenStorage,
    this.userUseCase,
    this.ref,
  ) : super(const AuthState()) {
    _checkAuthStatus();
  }

  AuthState get currentState => state;

  Future<void> _checkAuthStatus() async {
    final accessToken = await tokenStorage.accessToken;

    if (accessToken != null && accessToken.isNotEmpty) {
      try {
        // Token varsa user bilgilerini API'den çek
        final user = await userUseCase();

        // User bilgilerini kontrol et
        if (user.data != null) {
          state = state.copyWith(isAuthenticated: true, user: user);
        } else {
          // User bilgileri boşsa authenticated değil
          state = state.copyWith(isAuthenticated: false, user: null);
        }
      } catch (e) {
        // API çağrısı başarısız olursa token'ı temizle
        await tokenStorage.clear();
        state = state.copyWith(isAuthenticated: false, user: null);
      }
    } else {
      state = state.copyWith(isAuthenticated: false, user: null);
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await loginUseCase(email, password);
      await tokenStorage.saveTokens(access: user.data?.token);
      state = state.copyWith(
        isLoading: false,
        user: user,
        isAuthenticated: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> register(Map<String, dynamic> data) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await registerUseCase(data);
      await tokenStorage.saveTokens(access: user.data?.token);
      state = state.copyWith(
        isLoading: false,
        user: user,
        isAuthenticated: true,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
   Future<void> getUser() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await userUseCase();
      await tokenStorage.saveTokens(access: user.data?.token);
      state = state.copyWith(
        isLoading: false,
        user: user,
        isAuthenticated: true,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> logout() async {
    await tokenStorage.clear();
    state = const AuthState();
    
    // Upload state'i de temizle
    ref.invalidate(uploadViewModelProvider);
  }

  /// Kullanıcının profil fotoğrafını günceller
  void updateUserPhotoUrl(String photoUrl) {
    if (state.user?.data != null) {
      final updatedUser = UserEntity(
        response: state.user!.response,
        data: UserModel(
          mongoId: state.user!.data!.mongoId,
          id: state.user!.data!.id,
          name: state.user!.data!.name,
          email: state.user!.data!.email,
          photoUrl: photoUrl,
          token: state.user!.data!.token,
        ),
      );
      state = state.copyWith(user: updatedUser);
    }
  }

}
