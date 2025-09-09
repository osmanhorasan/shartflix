import 'package:shartflix/shared/model/base_response_model.dart';
import 'movie_model.dart';

class MoviesPaginationModel {
  final int totalCount;
  final int perPage;
  final int maxPage;
  final int currentPage;

  const MoviesPaginationModel({
    required this.totalCount,
    required this.perPage,
    required this.maxPage,
    required this.currentPage,
  });

  factory MoviesPaginationModel.fromJson(Map<String, dynamic> json) {
    return MoviesPaginationModel(
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      perPage: (json['perPage'] as num?)?.toInt() ?? 0,
      maxPage: (json['maxPage'] as num?)?.toInt() ?? 0,
      currentPage: (json['currentPage'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'totalCount': totalCount,
      'perPage': perPage,
      'maxPage': maxPage,
      'currentPage': currentPage,
    };
  }
}

class MoviesDataModel {
  final List<MovieModel> movies;
  final MoviesPaginationModel pagination;

  const MoviesDataModel({required this.movies, required this.pagination});

  factory MoviesDataModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> list = (json['movies'] as List?) ?? <dynamic>[];
    return MoviesDataModel(
      movies: list
          .whereType<Map<String, dynamic>>()
          .map(MovieModel.fromJson)
          .toList(),
      pagination: MoviesPaginationModel.fromJson(
        (json['pagination'] as Map<String, dynamic>? ?? <String, dynamic>{}),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'movies': movies.map((e) => e.toJson()).toList(),
      'pagination': pagination.toJson(),
    };
  }
}

class MovieResponseModel extends BaseResponseModel<MoviesDataModel> {
  const MovieResponseModel({required super.response, super.data});

  factory MovieResponseModel.fromJson(Map<String, dynamic> json) {
    final Object? responseObj = json['response'];
    final ResponseStatus resp = responseObj is Map<String, dynamic>
        ? ResponseStatus.fromJson(responseObj)
        : const ResponseStatus(code: 200, message: '');

    final Object? dataObj = json['data'];
    final MoviesDataModel? data = dataObj is Map<String, dynamic>
        ? MoviesDataModel.fromJson(dataObj)
        : null;

    return MovieResponseModel(response: resp, data: data);
  }

  @override
  Map<String, dynamic> toJson(Object? Function(MoviesDataModel value) toJsonT) {
    return <String, dynamic>{
      'response': response.toJson(),
      'data': data == null ? null : toJsonT(data as MoviesDataModel),
    };
  }
}


