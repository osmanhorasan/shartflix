class UserModel {
  final String _id;
  final String id;
  final String name;
  final String email;
  final String photoUrl;
  final String token;

  UserModel({
    required String mongoId,
    required this.id,
    required this.name,
    required this.email,
    required this.photoUrl,
    required this.token,
  }) : _id = mongoId;

  String get mongoId => _id;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      mongoId: json['_id'] as String,
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      photoUrl: json['photoUrl'] as String,
      token: json['token'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': _id,
      'id': id,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'token': token,
    };
  }
}

