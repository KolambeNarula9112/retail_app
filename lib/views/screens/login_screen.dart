// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/configure/helper.dart';
import 'package:retailopedia/model/preference_model.dart';
import 'package:retailopedia/services/auth_api_services.dart';
import 'package:retailopedia/services/preference_services.dart';
import 'package:retailopedia/views/screens/forgot_screen.dart';
import 'package:retailopedia/views/screens/home_screen.dart';
import 'package:retailopedia/views/screens/signup_screen.dart';
import 'package:screen_loading_handler/screen_loading_controller.dart';
import 'package:screen_loading_handler/screen_loading_handler.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final ScreenLoadingController _loadingHandler = ScreenLoadingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  // bool _isTyping = false;
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() {
      // setState(() {
      //   _isTyping = _emailController.text.isNotEmpty;
      // });
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenLoadingHandler(
      controller: _loadingHandler,
      backgroundColor: Colors.transparent,
      loadingBoxColor: Colors.black,
      loadingIndicatorColor: Colors.white,
      child: Scaffold(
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
              const SizedBox(height: 32),
              Text('Log In', style: Theme.of(context).textTheme.headlineLarge
                  // TextStyle(
                  //   fontSize: 28,
                  //   fontWeight: FontWeight.bold,
                  // ),
                  ),
              const SizedBox(height: 8),
              Text('Please enter your username and password to log in to your account.',
                  style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 45),
              TextField(
                controller: _emailController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.email_outlined, color: CustomColors.black),
                    labelText: 'Input your email',
                    labelStyle: Theme.of(context).textTheme.displayMedium),
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
              ),
              const SizedBox(height: 21),
              TextField(
                controller: _passwordController,
                style: Theme.of(context).textTheme.displayMedium,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock_outline),
                  labelText: 'Password',
                  labelStyle: Theme.of(context).textTheme.displayMedium,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: CustomColors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                obscureText: !_isPasswordVisible,
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotScreen()));
                  },
                  child: Text('Forgot Password?',
                      style: Theme.of(context).textTheme.displayMedium!.copyWith(color: CustomColors.blue)
                      // TextStyle(
                      //   color: CustomColors.blue,
                      // ),
                      ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _submitLogin(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColors.black,
                  foregroundColor: CustomColors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  minimumSize: const Size(double.infinity, 50),
                  maximumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                  'Log In',
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(color: CustomColors.white),
                ),
              ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen()));
                },
                style: const ButtonStyle(overlayColor: WidgetStatePropertyAll(Colors.transparent)),
                child: Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: Theme.of(context).textTheme.displayMedium!,
                      children: [
                        TextSpan(
                          text: 'Sign Up',
                          style: Theme.of(context).textTheme.displayMedium!.copyWith(color: CustomColors.blue),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submitLogin() async {
    try {
      _loadingHandler.startLoading();

      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      if (email.isEmpty) {
        throw 'Please enter your email.';
      } else if (password.isEmpty) {
        throw 'Please enter your password.';
      }

      final response = await AuthAPIServices.login(email: email, password: password);

      switch (response.statusCode) {
        case 200:
          Helper.snacker(context, 'Login successful.');
          final data = jsonDecode(response.body);
          final token = data["token"];
          final id = data["data"]["userId"];
          final name = data["data"]["userName"];
          final email = data["data"]["emailId"];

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
          throw 'Invalid or missing parameters.';
        case 401:
          throw 'Invalid email or password.';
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
