class LogoutModel {
  final String accessToken;

  LogoutModel({required this.accessToken});

  factory LogoutModel.fromJson(Map<String, dynamic> json) {
    return LogoutModel(accessToken: json['accessToken'] ?? '');
  }

  Map<String, dynamic> toJson() => {'accessToken': accessToken};
}
