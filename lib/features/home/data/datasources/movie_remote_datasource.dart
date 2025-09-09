import 'package:dio/dio.dart';
import 'package:shartflix/core/network/dio_client.dart';
import 'package:shartflix/features/home/data/model/movie_response_model.dart';
import 'package:shartflix/features/home/data/model/movie_model.dart';
import '../../../../core/constants/app_constants.dart';

class MovieRemoteDataSource {
  final DioClient dioClient;
  MovieRemoteDataSource(this.dioClient);

  Future<MovieResponseModel> getMovies(int page) async {
    final Response response = await dioClient.dio.get(
      AppConstants.list,
      queryParameters: {"page": page},
    );

    final dynamic body = response.data;
    final Map<String, dynamic> safeJson = body is Map<String, dynamic>
        ? body
        : <String, dynamic>{};
    return MovieResponseModel.fromJson(safeJson);
  }

  Future<List<MovieModel>> getFavoriteMovies() async {
    final Response response = await dioClient.dio.get(
      AppConstants.favorite,
    );
    final dynamic body = response.data;
    if (body is Map<String, dynamic>) {
      final Object? dataObj = body['data'];
      if (dataObj is List) {
        return dataObj
            .whereType<Map<String, dynamic>>()
            .map(MovieModel.fromJson)
            .toList();
      }
    }
    return <MovieModel>[];
  }
}
