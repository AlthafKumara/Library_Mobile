class ProfileLoginModel {
  final String id;
  final String name;
  final String gender;
  final String photoProfile;
  final String? role;

  ProfileLoginModel({
    required this.id,
    required this.name,
    required this.gender,
    required this.photoProfile,
    this.role,
  });

  factory ProfileLoginModel.fromJson(Map<String, dynamic> json) {
    return ProfileLoginModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      gender: json['gender'] ?? '',
      photoProfile: json['photo_profile'] ?? '',
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'gender': gender,
    'photo_profile': photoProfile,
    'role': role,
  };
}
