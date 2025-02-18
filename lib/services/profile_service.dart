import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:retailopedia/configure/helper.dart';
import 'package:retailopedia/model/profile_model.dart';
import 'package:retailopedia/services/preference_services.dart';

class ProfileService {
  final String apiUrl = '${Helper.baseUrl}/api/retailopedia/get-profile-deta';
  // final String apiUrl =
  //     'https://uat.cms.retailopedia.waysdatalabs.com/api/retailopedia/get-profile-deta';

  Future<ProfileModel?> fetchProfile(int id) async {
    try {
      print("Fetching token from preferences...");
      final token = await PreferenceServices.getToken();
      print("Token: $token");

      print("Sending request to fetch profile for id: $id");
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"id": id}),
      );

      print("Response status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        print("Response body: ${response.body}");

        if (jsonResponse['status'] == 'success') {
          print("Profile data fetched successfully.");
          return ProfileModel.fromJson(jsonResponse['data']);
        } else {
          print("Failed to fetch profile. Status: ${jsonResponse['status']}");
        }
      } else {
        print(
            "Error: Server responded with status code ${response.statusCode}");
      }
      return null;
    } catch (e) {
      print("Error fetching profile: $e");
      return null;
    }
  }

  final String updateApiUrl =
      'https://uat.cms.retailopedia.waysdatalabs.com/api/retailopedia/profile';
  Future<bool> updateProfile(ProfileModel profile) async {
    try {
      print("Fetching token from preferences...");
      final token = await PreferenceServices.getToken();
      print("Token: $token");

      var request = http.MultipartRequest('POST', Uri.parse(updateApiUrl))
        ..headers.addAll({
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        })
        ..fields['id'] = profile.id.toString()
        ..fields['fullName'] = profile.fullName
        ..fields['emailId'] = profile.emailId
        ..fields['phoneNumber'] = profile.phoneNumber
        ..fields['dob'] = profile.dob ?? ''
        ..fields['gender'] = profile.gender ?? '';

      print("Profile fields being sent:");
      request.fields.forEach((key, value) {
        print("$key: $value");
      });

      // If there's a profile picture to upload, add it
      if (profile.profilePicture != null &&
          profile.profilePicture!.isNotEmpty) {
        print("Attaching profile picture: ${profile.profilePicture}");
        request.files.add(await http.MultipartFile.fromPath(
          'profilePicture',
          profile.profilePicture!,
        ));
      }

      print("Sending request to update profile...");
      final response = await request.send();

      if (response.statusCode == 200) {
        final responseData = await response.stream.bytesToString();
        final jsonResponse = jsonDecode(responseData);
        print("Response body: $jsonResponse");

        if (jsonResponse['status'] == 'success') {
          print("Profile updated successfully.");
          return true;
        } else {
          print("Failed to update profile: ${jsonResponse['message']}");
        }
      } else {
        print(
            "Error: Server responded with status code ${response.statusCode}");
      }
      return false;
    } catch (e) {
      print("Error updating profile: $e");
      return false;
    }
  }
}
