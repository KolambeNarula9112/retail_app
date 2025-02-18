import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/services/auth_api_services.dart';
import 'package:retailopedia/views/screens/login_screen.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isTypingEmail = false;
  bool _isTypingOtp = false;
  bool _isTypingPassword = false;
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  int _currentStep = 1;
  String? _emailError;
  String? _otpError;
  String? _passwordError;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() {
      setState(() {
        _isTypingEmail = _emailController.text.isNotEmpty;
        if (_emailError != null) {
          _emailError = null;
        }
      });
    });
    _otpController.addListener(() {
      setState(() {
        _isTypingOtp = _otpController.text.isNotEmpty;
        if (_otpError != null) {
          _otpError = null;
        }
      });
    });
    _passwordController.addListener(() {
      setState(() {
        _isTypingPassword = _passwordController.text.isNotEmpty;
        if (_passwordError != null) {
          _passwordError = null;
        }
      });
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _validateFields() {
    bool isValid = true;

    if (_currentStep == 1) {
      if (_emailController.text.isEmpty) {
        setState(() {
          _emailError = 'Please enter your email';
        });
        isValid = false;
      }
    } else {
      if (_otpController.text.isEmpty) {
        setState(() {
          _otpError = 'Please enter OTP';
        });
        isValid = false;
      }

      if (_passwordController.text.isEmpty) {
        setState(() {
          _passwordError = 'Please enter new password';
        });
        isValid = false;
      }
    }

    return isValid;
  }

  Future<void> _handleRequestForgotPassword() async {
    if (!_validateFields()) return;

    setState(() {
      _isLoading = true;
      _emailError = null;
    });

    try {
      final response = await AuthAPIServices.requestForgotPassword(
        email: _emailController.text.trim(),
      );

      if (mounted) {
        if (response.statusCode == 200) {
          final responseData = json.decode(response.body);
          if (responseData['status'] == 'success') {
            setState(() {
              _currentStep = 2;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Password reset email sent successfully'),
                backgroundColor: Colors.green,
              ),
            );
          } else {
            setState(() {
              _emailError = 'Failed to send reset email';
            });
          }
        } else {
          setState(() {
            _emailError = 'Failed to send reset email. Please try again.';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _emailError = 'An error occurred. Please try again.';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleVerifyForgotPassword() async {
    if (!_validateFields()) return;

    setState(() {
      _isLoading = true;
      _otpError = null;
      _passwordError = null;
    });

    try {
      final response = await AuthAPIServices.verifyForgotPasswordsword(
        email: _emailController.text.trim(),
        otp: _otpController.text.trim(),
        newPassword: _passwordController.text,
      );

      if (mounted) {
        if (response.statusCode == 200) {
          final responseData = json.decode(response.body);
          if (responseData['status'] == 'success') {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Password reset successful'),
                backgroundColor: Colors.green,
              ),
            );

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Failed to reset password. Please try again.'),
                backgroundColor: Colors.red,
              ),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  'Failed to reset password. Please check OTP and try again.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('An error occurred. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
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
                const SizedBox(height: 30),
                Text('Forgot Password',
                    style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 8),
                Text('Please follow the steps to reset your password.',
                    style: Theme.of(context).textTheme.displaySmall),
                const SizedBox(height: 30),

                // Email Field
                TextField(
                  controller: _emailController,
                  enabled: !_isLoading && _currentStep == 1,
                  style: TextStyle(
                    color:
                        _isTypingEmail ? CustomColors.black : CustomColors.grey,
                  ),
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: _isTypingEmail
                          ? CustomColors.black
                          : CustomColors.grey,
                    ),
                    labelText: 'Input your email',
                    labelStyle:
                        Theme.of(context).textTheme.displayMedium?.copyWith(
                              color: _isTypingEmail
                                  ? CustomColors.black
                                  : CustomColors.grey,
                            ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(
                        color: _isTypingEmail
                            ? CustomColors.black
                            : CustomColors.grey,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(
                        color: _isTypingEmail
                            ? CustomColors.black
                            : CustomColors.grey,
                      ),
                    ),
                    errorText: _emailError,
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: const BorderSide(
                        color: Colors.red,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: const BorderSide(
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Step 2: OTP and Password Fields
                if (_currentStep == 2) ...[
                  TextField(
                    controller: _otpController,
                    enabled: !_isLoading,
                    keyboardType: TextInputType.number,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: _isTypingOtp
                              ? CustomColors.black
                              : CustomColors.grey,
                        ),
                    // TextStyle(
                    //   color:
                    //       _isTypingOtp ? CustomColors.black : CustomColors.grey,
                    // ),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.password,
                        color: _isTypingOtp
                            ? CustomColors.black
                            : CustomColors.grey,
                      ),
                      labelText: 'Enter OTP',
                      labelStyle:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                color: _isTypingOtp
                                    ? CustomColors.black
                                    : CustomColors.grey,
                              ),
                      // TextStyle(
                      //   color: _isTypingOtp
                      //       ? CustomColors.black
                      //       : CustomColors.grey,
                      // ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                          color: _isTypingOtp
                              ? CustomColors.black
                              : CustomColors.grey,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                          color: _isTypingOtp
                              ? CustomColors.black
                              : CustomColors.grey,
                        ),
                      ),
                      errorText: _otpError,
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Colors.red,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // New Password Field
                  TextField(
                    controller: _passwordController,
                    enabled: !_isLoading,
                    obscureText: !_isPasswordVisible,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: _isTypingPassword
                              ? CustomColors.black
                              : CustomColors.grey,
                        ),
                    // TextStyle(
                    //   color: _isTypingPassword
                    //       ? CustomColors.black
                    //       : CustomColors.grey,
                    // ),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: _isTypingPassword
                            ? CustomColors.black
                            : CustomColors.grey,
                      ),
                      labelText: 'New Password',
                      labelStyle:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                color: _isTypingPassword
                                    ? CustomColors.black
                                    : CustomColors.grey,
                              ),
                      //  TextStyle(
                      //   color: _isTypingPassword
                      //       ? CustomColors.black
                      //       : CustomColors.grey,
                      // ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                          color: _isTypingPassword
                              ? CustomColors.black
                              : CustomColors.grey,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                          color: _isTypingPassword
                              ? CustomColors.black
                              : CustomColors.grey,
                        ),
                      ),
                      errorText: _passwordError,
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Colors.red,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Colors.red,
                        ),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 40),

                // Action Button (Next or Confirm)
                ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () {
                          if (_currentStep == 1) {
                            _handleRequestForgotPassword();
                          } else {
                            _handleVerifyForgotPassword();
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CustomColors.black,
                    foregroundColor: CustomColors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5)),
                    minimumSize: const Size(double.infinity, 50),
                    maximumSize: const Size(double.infinity, 50),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: CustomColors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          _currentStep == 1 ? 'Next' : 'Confirm',
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium!
                              .copyWith(color: CustomColors.white),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
