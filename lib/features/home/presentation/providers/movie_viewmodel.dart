import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/features/home/data/model/movie_model.dart';
import 'package:shartflix/features/home/data/model/movie_response_model.dart';
import 'package:shartflix/features/home/domain/entities/movie_entity.dart';
import 'package:shartflix/features/home/domain/usecases/movie_usecase.dart';

class MovieState {
  final bool isLoading;
  final bool isLoadingMore;
  final MovieEntity? entity;
  final String? error;
  final int currentPage;

  const MovieState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.entity,
    this.error,
    this.currentPage = 1,
  });

  List<MovieModel> get movies => entity?.data?.movies ?? <MovieModel>[];
  bool get hasMore {
    final maxPage = entity?.data?.pagination.maxPage ?? 0;
    return currentPage < maxPage;
  }

  MovieState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    MovieEntity? entity,
    String? error,
    int? currentPage,
  }) {
    return MovieState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      entity: entity ?? this.entity,
      error: error,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class MovieViewModel extends StateNotifier<MovieState> {
  final MovieUseCase movieUseCase;

  MovieViewModel(this.movieUseCase) : super(const MovieState());

  Future<void> fetchMovies({int page = 1}) async {
    // İlk sayfada tam ekran loading, diğer sayfalarda sadece alt yükleme göstergesi
    if (page == 1) {
      state = state.copyWith(isLoading: true, isLoadingMore: false, error: null);
    } else {
      // ardışık çağrıları önlemek için halihazırda yükleniyorsa çık
      if (state.isLoadingMore) return;
      state = state.copyWith(isLoadingMore: true, error: null);
    }
    try {
      final MovieEntity result = await movieUseCase(page);
      // Sayfa 1 ise doğrudan ata; değilse filmleri biriktir
      if (page == 1 || state.entity?.data == null) {
        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          entity: result,
          currentPage: page,
        );
      } else {
        final prevMovies = state.entity!.data!.movies;
        final newMovies = result.data?.movies ?? <MovieModel>[];
        final mergedMovies = <MovieModel>[...prevMovies, ...newMovies];

        final mergedData = MoviesDataModel(
          movies: mergedMovies,
          pagination: result.data!.pagination,
        );

        final mergedEntity = MovieEntity(
          response: result.response,
          data: mergedData,
        );

        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          entity: mergedEntity,
          currentPage: page,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, isLoadingMore: false, error: e.toString());
    }
  }
}
