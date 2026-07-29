// lib/feature/auth/complete_profile/models/complete_profile_model.dart

class CompleteProfileModel {
  final String id;
  final String name;
  final String gender;
  final String? photoProfile;

  CompleteProfileModel({
    required this.id,
    required this.name,
    required this.gender,
    this.photoProfile,
  });

  factory CompleteProfileModel.fromJson(Map<String, dynamic> json) {
    return CompleteProfileModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      photoProfile: json['photo_profile'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'gender': gender,
        'photo_profile': photoProfile,
      };
}
