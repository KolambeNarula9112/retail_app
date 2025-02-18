import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/configure/helper.dart';
import 'package:retailopedia/services/auth_api_services.dart';
import 'package:retailopedia/views/screens/contact_us_screen.dart';
import 'package:retailopedia/views/screens/edit_profile_screen.dart';
import 'package:retailopedia/views/screens/privacy_policy_screen.dart';
import 'package:retailopedia/views/screens/term_condition_screen.dart';

class SettingTab extends StatelessWidget {
  const SettingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CustomColors.backgroundColor,
      child: Column(
        children: [
          // Profile Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.purple[200],
                          child: ClipOval(
                            child: Image.asset(
                              'assets/profile.png',
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => const Icon(
                                Icons.person,
                                size: 32,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 25),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Fahmi Haecal",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        TextButton(
                          style: ButtonStyle(
                            foregroundColor: const WidgetStatePropertyAll(Colors.black),
                            side: const WidgetStatePropertyAll(
                              BorderSide(
                                color: Colors.grey,
                                width: 1,
                              ),
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ProfileEditScreen(),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Text(
                                "My Profile",
                                style: Theme.of(context).textTheme.labelSmall!.copyWith(color: CustomColors.grey),
                              ),
                              const SizedBox(width: 10),
                              const Icon(
                                Icons.arrow_forward_ios_outlined,
                                size: 12,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: ListView(
                children: [
                  _buildMenuItem(
                    context: context,
                    icon: Icons.star_border,
                    title: 'Review',
                    onTap: () {
                      Helper.snacker(context, "Review available after the app is published");
                    },
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.trending_up,
                    title: 'Contact us',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactUsScreen()));
                    },
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.chat_bubble_outline,
                    title: 'Privacy Policy',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()));
                    },
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.chat_bubble_outline,
                    title: 'Term & Conditions',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const TermsConditionsScreen()));
                    },
                  ),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.logout,
                    title: 'Logout',
                    onTap: () async {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text(
                              'Logout',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            content: Text(
                              'Are you sure you want to logout?',
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop(); // Close dialog
                                },
                                child: Text(
                                  'Cancel',
                                  style: Theme.of(context).textTheme.displayMedium,
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                  Navigator.of(context).pop(); // Close dialog
                                  await AuthAPIServices.logout(context);
                                },
                                child: Text('Logout',
                                    style: Theme.of(context).textTheme.displayMedium!.copyWith(color: Colors.red)),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.black12,
            width: 0.5,
          ),
        ),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.grey,
          size: 24,
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_outlined,
          color: Colors.grey,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }
}
