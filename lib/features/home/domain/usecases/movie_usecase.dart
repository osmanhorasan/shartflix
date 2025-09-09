import 'package:shartflix/features/home/domain/entities/movie_entity.dart';
import 'package:shartflix/features/home/domain/repositories/movie_repository.dart';
import 'package:shartflix/features/home/data/model/movie_model.dart';

class MovieUseCase {
  final MovieRepository repository;
  MovieUseCase(this.repository);

  Future<MovieEntity> call(int page) {
    return repository.getMovies(page);
  }
}

class FavoriteMoviesUseCase {
  final MovieRepository repository;
  FavoriteMoviesUseCase(this.repository);

  Future<List<MovieModel>> call() {
    return repository.getFavoriteMovies();
  }
}
