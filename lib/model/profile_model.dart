class ProfileModel {
  final int id;
  final String fullName;
  final String emailId;
  final String phoneNumber;
  final String? dob;
  final String? gender;
  final String? profilePicture;

  ProfileModel({
    required this.id,
    required this.fullName,
    required this.emailId,
    required this.phoneNumber,
    this.dob,
    this.gender,
    this.profilePicture,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      fullName: json['fullName'] ?? '',
      emailId: json['emailId'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      dob: json['dob'],
      gender: json['gender'],
      profilePicture: json['profilePicture'],
    );
  }
}
