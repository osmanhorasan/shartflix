import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:shartflix/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:shartflix/features/auth/domain/repositories/auth_repository.dart';
import 'package:shartflix/features/auth/domain/usecases/login_usecase.dart';
import 'package:shartflix/features/auth/domain/usecases/register_usecase.dart';
import 'package:shartflix/features/auth/domain/usecases/user_usecase.dart';
import '../../../../../core/network/dio_client.dart';
import '../../../../../core/storage/token_storage.dart';
import 'auth_viewmodel.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final dioClientProvider = Provider<DioClient>((ref) {
  final storage = ref.read(tokenStorageProvider);
  return DioClient(storage);
});

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dio = ref.read(dioClientProvider);
  return AuthRemoteDataSource(dio);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remote = ref.read(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remote);
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repo = ref.read(authRepositoryProvider);
  return LoginUseCase(repo);
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  final repo = ref.read(authRepositoryProvider);
  return RegisterUseCase(repo);
});

final userUseCaseProvider = Provider<UserUsecase>((ref) {
  final repo = ref.read(authRepositoryProvider);
  return UserUsecase(repo);
});

final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>((
  ref,
) {
  final login = ref.read(loginUseCaseProvider);
  final register = ref.read(registerUseCaseProvider);
  final storage = ref.read(tokenStorageProvider);
  final user = ref.read(userUseCaseProvider);
  return AuthViewModel(login, register, storage, user, ref);
});
