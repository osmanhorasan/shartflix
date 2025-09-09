import 'package:shartflix/features/home/data/model/movie_response_model.dart';
import 'package:shartflix/shared/model/base_response_model.dart';

class MovieEntity extends BaseResponseModel<MoviesDataModel> {
  MovieEntity({required super.response, required super.data});
}
