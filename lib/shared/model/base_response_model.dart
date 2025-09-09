class BaseResponseModel<T> {
  final ResponseStatus response;
  final T? data;

  const BaseResponseModel({required this.response, this.data});

  factory BaseResponseModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return BaseResponseModel<T>(
      response: ResponseStatus.fromJson(json['response'] as Map<String, dynamic>),
      data: json.containsKey('data') ? fromJsonT(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) {
    return <String, dynamic>{
      'response': response.toJson(),
      'data': data == null ? null : toJsonT(data as T),
    };
  }

  bool get isSuccess => response.code == 200;
}

class ResponseStatus {
  final int code;
  final String message;

  const ResponseStatus({required this.code, required this.message});

  factory ResponseStatus.fromJson(Map<String, dynamic> json) {
    return ResponseStatus(
      code: (json['code'] as num?)?.toInt() ?? 0,
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'code': code,
      'message': message,
    };
  }
}

