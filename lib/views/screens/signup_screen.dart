// ignore_for_file: use_build_context_synchronously

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/configure/helper.dart';
import 'package:retailopedia/services/auth_api_services.dart';
import 'package:retailopedia/views/screens/otp_screen.dart';
import 'package:screen_loading_handler/screen_loading_controller.dart';
import 'package:screen_loading_handler/screen_loading_handler.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _loadingHandler = ScreenLoadingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _passwordVisible = false;
  final _confirmPasswordController = TextEditingController();
  bool _confirmPasswordVisible = false;
  String? _profilePicPath;

  @override
  Widget build(BuildContext context) {
    return ScreenLoadingHandler(
      controller: _loadingHandler,
      backgroundColor: Colors.transparent,
      loadingBoxColor: Colors.black,
      loadingIndicatorColor: Colors.white,
      child: Scaffold(
        backgroundColor: CustomColors.backgroundColor,
        body: SingleChildScrollView(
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
                        // height: 7.16 / 10,
                        letterSpacing: 0.80,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Sign Up', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 8),
              Text(
                  "To register for an account, complete the registration form with your correct information and click the 'Register' button.",
                  // style: TextStyle(
                  //   fontSize: 14,
                  //   color: Colors.black54,
                  // ),
                  style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.black54)),
              const SizedBox(height: 30),
              Center(
                child: GestureDetector(
                  onTap: () => _pickImage(),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey.shade300,
                        backgroundImage: (_profilePicPath != null) ? FileImage(File(_profilePicPath!)) : null,
                      ),
                      const Icon(Icons.camera_alt_outlined, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _nameController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: InputDecoration(
                  labelText: 'Name',
                  labelStyle: Theme.of(context).textTheme.displayMedium,
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                onTapOutside: (focusNode) => FocusScope.of(context).requestFocus(FocusNode()),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _phoneNumberController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  labelStyle: Theme.of(context).textTheme.displayMedium,
                  prefixIcon: const Icon(Icons.phone_outlined),
                ),
                keyboardType: TextInputType.phone,
                onTapOutside: (focusNode) => FocusScope.of(context).requestFocus(FocusNode()),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _emailController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: Theme.of(context).textTheme.displayMedium,
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
                onTapOutside: (focusNode) => FocusScope.of(context).requestFocus(FocusNode()),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: Theme.of(context).textTheme.displayMedium,
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: (_passwordVisible)
                        ? const Icon(Icons.visibility_off_outlined)
                        : const Icon(Icons.visibility_outlined),
                    onPressed: () {
                      setState(() {
                        _passwordVisible = !_passwordVisible;
                      });
                    },
                  ),
                ),
                onTapOutside: (focusNode) => FocusScope.of(context).requestFocus(FocusNode()),
                obscureText: !_passwordVisible,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _confirmPasswordController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  labelStyle: Theme.of(context).textTheme.displayMedium,
                  prefixIcon: const Icon(Icons.visibility_outlined),
                  suffixIcon: IconButton(
                    icon: (_confirmPasswordVisible)
                        ? const Icon(Icons.visibility_off_outlined)
                        : const Icon(Icons.visibility_outlined),
                    onPressed: () {
                      setState(() {
                        _confirmPasswordVisible = !_confirmPasswordVisible;
                      });
                    },
                  ),
                ),
                onTapOutside: (focusNode) => FocusScope.of(context).requestFocus(FocusNode()),
                obscureText: !_confirmPasswordVisible,
              ),
              const SizedBox(height: 36),
              ElevatedButton(
                onPressed: () => _submitForm(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  minimumSize: const Size(double.infinity, 50),
                  maximumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                  'Sign Up',
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(color: CustomColors.white),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'By Sign Up, you agree to our',
                  style: Theme.of(context).textTheme.labelSmall!.copyWith(color: CustomColors.grey),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(overlayColor: Colors.transparent),
                  child: Text('Terms of Service and Privacy Policy',
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(decoration: TextDecoration.underline)
                      // TextStyle(
                      //   fontSize: 12,
                      //   decoration: TextDecoration.underline,
                      // ),
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    try {
      final imagePicker = ImagePicker();
      final path = await imagePicker.pickImage(source: ImageSource.gallery);
      if (path != null) {
        setState(() {
          _profilePicPath = path.path;
        });
      }
    } catch (e) {
      Helper.snacker(context, 'Something went wrong. Please try again later.');
    }
  }

  Future<void> _submitForm() async {
    try {
      _loadingHandler.startLoading();
      final name = _nameController.text;
      final email = _emailController.text;
      final phoneNumber = _phoneNumberController.text;
      final password = _passwordController.text;
      final confirmPassword = _confirmPasswordController.text;
      final profilePicPath = _profilePicPath;

      if (name.isEmpty || email.isEmpty || phoneNumber.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
        throw 'Please fill all the fields.';
      }

      if (password != confirmPassword) {
        throw 'Passwords do not match.';
      }

      final response = await AuthAPIServices.registerRequest(
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
        profilePicPath: profilePicPath,
      );
      switch (response.statusCode) {
        case 200:
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OtpScreen(email: email),
            ),
          );

          break;
        case 400:
          throw 'Invalid or missing parameters.';
        case 409:
          throw 'Email already exists. Please login.';
        case 413:
          throw 'File too large. Please upload a smaller file.';
        case 415:
          throw 'Unsupported file type. Please upload a valid file.';
        case 500:
          throw 'Server error. Please try again later.';
        default:
          throw '${response.statusCode}: ${response.reasonPhrase}';
      }
    } on SocketException catch (_) {
      Helper.snacker(context, 'No internet connection. Please try again later.');
    } catch (e) {
      Helper.snacker(context, '$e');
    } finally {
      _loadingHandler.stopLoading();
    }
  }
}
