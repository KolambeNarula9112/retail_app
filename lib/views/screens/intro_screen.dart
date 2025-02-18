import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/services/preference_services.dart';
import 'package:retailopedia/views/screens/login_screen.dart';

class IntroductionScreen extends StatelessWidget {
  const IntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 50, right: 50, top: 30),
                child: Image.asset(
                  'assets/logo.png',
                  fit: BoxFit.cover,
                  height: 60,
                  width: double.infinity,
                ),
              ),
              Text(
                "STORIES. STRATEGIES. CONNECTIONS.",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      // height: 7.16 / 10,
                      letterSpacing: 0.80,
                    ),
              ),
              Image.asset(
                "assets/intro_page.png",
                height: 350,
              ),
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                child: Text(
                    textAlign: TextAlign.center,
                    "Retail's Most Definitive Platform for Knowledge, Intelligence and Networking in the Middle East",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(color: CustomColors.black)),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                child: Text(
                    textAlign: TextAlign.center,
                    "Retailopedia is the ultimate digital index for the retail world. It documents leaders’ journeys, decodes retail strategies and connects the entire retail community. Part knowledge resource, part social network, part data powerhouse. Built for those who shape retail and those who aspire to.  Stories, strategies, connections. If it’s retail, it’s here.",
                    style: Theme.of(context).textTheme.bodySmall),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: ElevatedButton(
                  onPressed: () {
                    PreferenceServices.setIntroSeen();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text("Get Started",
                      style: Theme.of(context).textTheme.displayMedium!.copyWith(color: CustomColors.white)),
                ),
              ),
              const SizedBox(height: 40)
            ],
          ),
        ),
      ),
    );
  }
}
