import 'package:flutter/material.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/brand-name.png",
                        fit: BoxFit.fill,
                        height: 30,
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        'STORIES. STRATEGIES. CONNECTIONS.',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              letterSpacing: 0.80,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
                        const SizedBox(width: 7),
                        Text(
                          'Contact Us',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Have questions, feedback, or want to collaborate? Fill out the form below, and we’ll get back to you as soon as possible. Your thoughts matter to us!',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black87),
                ),
                const SizedBox(height: 40),
                const CustomTextField(icon: Icons.person, hintText: 'Name'),
                const SizedBox(height: 20),
                const CustomTextField(icon: Icons.email, hintText: 'Email'),
                const SizedBox(height: 20),
                const CustomTextField(icon: null, hintText: 'Message', maxLines: 4),
                const SizedBox(height: 80),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Submit',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white),
                    ),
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

class CustomTextField extends StatelessWidget {
  final IconData? icon;
  final String hintText;
  final int maxLines;

  const CustomTextField({super.key, this.icon, required this.hintText, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        prefixIcon: icon != null ? Icon(icon, color: Colors.grey) : null,
        hintText: hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      ),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
    );
  }
}
