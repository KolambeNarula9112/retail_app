class UserModel {
  UserData? data;
  String? token;

  UserModel({this.data, this.token});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.toJson(),
      'token': token,
    };
  }
}

class UserData {
  int? userId;
  int? userTypeId;
  String? userName;
  String? emailId;
  String? countryCode;
  String? phone;
  String? password;
  String? dob;
  String? gender;
  String? profilePicture;
  String? address;

  UserData({
    this.userId,
    this.userTypeId,
    this.userName,
    this.emailId,
    this.countryCode,
    this.phone,
    this.password,
    this.dob,
    this.gender,
    this.profilePicture,
    this.address,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      userId: json['userId'],
      userTypeId: json['userTypeId'],
      userName: json['userName'],
      emailId: json['emailId'],
      countryCode: json['countryCode'],
      phone: json['phone'],
      password: json['password'],
      dob: json['dob'],
      gender: json['gender'],
      profilePicture: json['profilePicture'],
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userTypeId': userTypeId,
      'userName': userName,
      'emailId': emailId,
      'countryCode': countryCode,
      'phone': phone,
      'password': password,
      'dob': dob,
      'gender': gender,
      'profilePicture': profilePicture,
      'address': address,
    };
  }
}
