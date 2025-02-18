// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:retailopedia/configure/helper.dart';
import 'package:retailopedia/views/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthAPIServices {
  static final baseUrl = Helper.baseUrl;

  static Future<Response> registerRequest({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
    required String? profilePicPath,
  }) async {
    final url = Uri.parse('$baseUrl/api/Register/request-register');
    final request = MultipartRequest('POST', url)
      ..fields['fullname'] = name
      ..fields['emailaddress'] = email
      ..fields['phonenumber'] = phoneNumber
      ..fields['Password'] = password;

    if (profilePicPath != null) {
      request.files.add(
        await MultipartFile.fromPath('ProfilePicture', profilePicPath),
      );
    }
    final streamedResponse = await request.send();
    final response = await Response.fromStream(streamedResponse);
    return response;
  }

  static Future<Response> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final url = Uri.parse('$baseUrl/api/Register/verify-register');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "EmailAddress": email,
        "Otp": otp,
      }),
    );
    return response;
  }

  static Future<Response> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$baseUrl/api/Login/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "EmailAddress": email,
        "Password": password,
      }),
    );
    return response;
  }

  static Future<Response> requestForgotPassword({required String email}) async {
    final url = Uri.parse('$baseUrl/api/Login/request-forgot-password');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(email),
    );
    return response;
  }

  static Future<Response> verifyForgotPasswordsword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    final url = Uri.parse('$baseUrl/api/Login/verify-forgot-password');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "EmailId": email,
        "Otp": otp,
        "NewPassword": newPassword,
      }),
    );
    return response;
  }

  static Future<void> logout(BuildContext context) async {
    try {
      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.clear();
      } catch (e) {
        debugPrint('Error clearing preferences: $e');
      }
      Navigator.pushAndRemoveUntil(//todo
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error during logout. Please try again.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  static Future<bool> isLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token') != null;
  }
}
