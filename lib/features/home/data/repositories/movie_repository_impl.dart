import 'package:shartflix/features/home/data/datasources/movie_remote_datasource.dart';
import 'package:shartflix/features/home/domain/entities/movie_entity.dart';
import 'package:shartflix/features/home/data/model/movie_model.dart';
import '../../domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remote;
  MovieRepositoryImpl(this.remote);

  @override
  Future<MovieEntity> getMovies(int page) async {
    final response = await remote.getMovies(page);
    return MovieEntity(response: response.response, data: response.data);
  }

  @override
  Future<List<MovieModel>> getFavoriteMovies() {
    return remote.getFavoriteMovies();
  }
}
