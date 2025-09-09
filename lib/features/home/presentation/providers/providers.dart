import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/network/dio_client.dart';
import '../../../../../core/storage/token_storage.dart';
import 'movie_viewmodel.dart';
import 'package:shartflix/features/home/data/datasources/movie_remote_datasource.dart';
import 'package:shartflix/features/home/data/repositories/movie_repository_impl.dart';
import 'package:shartflix/features/home/domain/repositories/movie_repository.dart';
import 'package:shartflix/features/home/domain/usecases/movie_usecase.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final dioClientProvider = Provider<DioClient>((ref) {
  final storage = ref.read(tokenStorageProvider);
  return DioClient(storage);
});

// Movie providers
final movieRemoteDataSourceProvider = Provider<MovieRemoteDataSource>((ref) {
  final dio = ref.read(dioClientProvider);
  return MovieRemoteDataSource(dio);
});

final movieRepositoryProvider = Provider<MovieRepository>((ref) {
  final remote = ref.read(movieRemoteDataSourceProvider);
  return MovieRepositoryImpl(remote);
});

final movieUseCaseProvider = Provider<MovieUseCase>((ref) {
  final repo = ref.read(movieRepositoryProvider);
  return MovieUseCase(repo);
});

final favoriteMoviesUseCaseProvider = Provider<FavoriteMoviesUseCase>((ref) {
  final repo = ref.read(movieRepositoryProvider);
  return FavoriteMoviesUseCase(repo);
});

final movieViewModelProvider =
    StateNotifierProvider<MovieViewModel, MovieState>((ref) {
      final usecase = ref.read(movieUseCaseProvider);
      return MovieViewModel(usecase);
    });
