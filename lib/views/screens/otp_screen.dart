// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/configure/helper.dart';
import 'package:retailopedia/model/preference_model.dart';
import 'package:retailopedia/services/auth_api_services.dart';
import 'package:retailopedia/services/preference_services.dart';
import 'package:retailopedia/views/screens/home_screen.dart';
import 'package:screen_loading_handler/screen_loading_controller.dart';
import 'package:screen_loading_handler/screen_loading_handler.dart';

class OtpScreen extends StatefulWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otpController = TextEditingController();
  final _loadingHandler = ScreenLoadingController();

  Future<void> _verifyOtp() async {
    try {
      _loadingHandler.startLoading();
      final otp = _otpController.text;

      if (otp.isEmpty) {
        throw Exception('Please enter the OTP.');
      }

      final response = await AuthAPIServices.verifyOtp(
        email: widget.email,
        otp: otp,
      );
      debugPrint('Response: ${response.statusCode} ${response.reasonPhrase}');

      switch (response.statusCode) {
        case 200:
          Helper.snacker(context, 'OTP verified successfully!');
          final data = jsonDecode(response.body);
          final token = data["token"];
          final id = data["data"]["UserId"];
          final name = data["data"]["UserName"];
          final email = data["data"]["EmailId"];

          await PreferenceServices.storeUserData(
            preference: PreferenceModel(
              id: id,
              name: name.toString(),
              email: email.toString(),
              token: token.toString(),
            ),
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
          );
          break;
        case 400:
          throw Exception('Invalid OTP or Email.');
        case 401:
          throw Exception('Unauthorized. OTP verification failed.');
        case 500:
          throw Exception('Server error. Please try again later.');
        default:
          throw Exception('${response.statusCode}: ${response.reasonPhrase}');
      }
    } on SocketException {
      Helper.snacker(context, 'No internet connection. Please try again later.');
    } on Exception catch (e) {
      Helper.snacker(context, e.toString().replaceAll('Exception: ', ''));
    } finally {
      _loadingHandler.stopLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenLoadingHandler(
      controller: _loadingHandler,
      backgroundColor: Colors.transparent,
      loadingBoxColor: Colors.black,
      loadingIndicatorColor: Colors.white,
      child: Scaffold(
        backgroundColor: CustomColors.backgroundColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 36),
              Center(
                child: Image.asset(
                  'assets/brand-name.png',
                  height: 34,
                  fit: BoxFit.fitHeight,
                ),
              ),
              Center(
                child: Text(
                  'STORIES. STRATEGIES. CONNECTIONS.',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        letterSpacing: 0.80,
                      ),
                ),
              ),
              const SizedBox(height: 32),
              Text('Enter OTP', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 8),
              Text('Please enter your OTP.',
                  style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.black54)),
              const SizedBox(height: 30),
              TextField(
                controller: _otpController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: const InputDecoration(
                  labelText: 'OTP',
                  prefixIcon: Icon(Icons.password),
                  border: OutlineInputBorder(),
                  hintText: '6-digit OTP',
                ),
                keyboardType: TextInputType.number,
                maxLength: 6,
                onChanged: (value) {
                  // Remove any non-digit characters
                  final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');
                  if (value != digitsOnly) {
                    _otpController.text = digitsOnly;
                    _otpController.selection = TextSelection.fromPosition(
                      TextPosition(offset: digitsOnly.length),
                    );
                  }
                },
              ),
              const SizedBox(height: 60),
              ElevatedButton(
                onPressed: _verifyOtp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  minimumSize: const Size(double.infinity, 50),
                  maximumSize: const Size(double.infinity, 50),
                ),
                child: Text('Confirm',
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(color: CustomColors.white)),
              ),
              const Spacer(flex: 5),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }
}
