// lib/feature/auth/register/models/register_model.dart

class RegisterModel {
  final String accessToken;
  final String userId;
  final String email;

  RegisterModel({
    required this.accessToken,
    required this.userId,
    required this.email,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      accessToken: json['accessToken'] ?? '',
      userId: json['user']?['userId'] ?? '',
      email: json['user']?['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'user': {
          'userId': userId,
          'email': email,
        },
      };
}
