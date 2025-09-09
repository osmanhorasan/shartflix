import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/features/profile/data/repositories/profile_upload_repository_impl.dart';
import 'package:shartflix/features/profile/domain/repositories/profile_upload_repository.dart';
import 'package:shartflix/features/profile/presentation/providers/profile_viewmodel.dart';
import '../../../../../core/network/dio_client.dart';
import '../../../../../core/storage/token_storage.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final dioClientProvider = Provider<DioClient>((ref) {
  final storage = ref.read(tokenStorageProvider);
  return DioClient(storage);
});
final profileUploadRepositoryProvider = Provider<ProfileUploadRepository>((
  ref,
) {
  final dioClient = ref.read(dioClientProvider); // DioClient provider’ını çağır
  return ProfileUploadRepositoryImpl(dioClient);
});

/// --- PROVIDER ---
final uploadViewModelProvider =
    StateNotifierProvider<UploadViewModel, UploadState>((ref) {
      final repo = ref.read(profileUploadRepositoryProvider); // Repo provider’ı
      return UploadViewModel(repo);
    });
