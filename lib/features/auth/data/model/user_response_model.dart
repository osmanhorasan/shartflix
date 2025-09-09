import 'package:shartflix/shared/model/base_response_model.dart';
import 'user_model.dart';

class UserResponseModel extends BaseResponseModel<UserModel> {
  const UserResponseModel({required super.response, super.data});

  factory UserResponseModel.fromJson(Map<String, dynamic> json) {
    final Object? responseObj = json['response'];
    final ResponseStatus resp = responseObj is Map<String, dynamic>
        ? ResponseStatus.fromJson(responseObj)
        : const ResponseStatus(code: 200, message: '');

    final Object? dataObj = json['data'];
    final UserModel? user =
        dataObj is Map<String, dynamic> ? UserModel.fromJson(dataObj) : null;

    return UserResponseModel(
      response: resp,
      data: user,
    );
  }

  @override
  Map<String, dynamic> toJson(Object? Function(UserModel value) toJsonT) {
    return <String, dynamic>{
      'response': response.toJson(),
      'data': data == null ? null : toJsonT(data as UserModel),
    };
  }
}