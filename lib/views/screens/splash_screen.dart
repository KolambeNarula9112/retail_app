// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:retailopedia/configure/helper.dart';
import 'package:retailopedia/services/preference_services.dart';
import 'package:retailopedia/views/screens/home_screen.dart';
import 'package:retailopedia/views/screens/intro_screen.dart';
import 'package:retailopedia/views/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    _navigateToStartScreen();
  }

  void _navigateToStartScreen() {
    Future.delayed(const Duration(seconds: 1), () async {
      try {
        final isLoggedIn = await PreferenceServices.isUserLoggedIn();
        if (mounted == false) throw 'Mounted Error';
        if (isLoggedIn == false) {
          final isIntroSeen = await PreferenceServices.isIntroSeen();
          if (isIntroSeen) {
            // Navigate to the login screen
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          } else {
            // Navigate to the intro screen
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const IntroductionScreen()),
            );
          }
        } else {
          // Navigate to the home screen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        }
      } on PlatformException catch (e) {
        // Catch revenuecat errors
        Helper.snacker(
          context,
          (e.code == '10') ? 'No internet connection. Try again' : '${e.message}',
        );
      } catch (e) {
        // Retry 3 times before throwing the error
        if (_counter <= 3) {
          _counter++;
          _navigateToStartScreen();
        } else {
          rethrow;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/icon/splash_icon.png',
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}
