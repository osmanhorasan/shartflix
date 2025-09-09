import 'package:shartflix/features/home/domain/entities/movie_entity.dart';
import 'package:shartflix/features/home/data/model/movie_model.dart';

abstract class MovieRepository {
  Future<MovieEntity> getMovies(int page);
  Future<List<MovieModel>> getFavoriteMovies();
}
