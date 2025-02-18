// custom_app_bar.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:retailopedia/configure/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Function()? onNotificationTap;
  final Function()? onProfileTap;
  final Function()? onBackTap;
  final double height;
  final bool showBackButton;

  const CustomAppBar({
    super.key,
    this.onNotificationTap,
    this.onProfileTap,
    this.onBackTap,
    this.height = 70.0,
    this.showBackButton = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(height),
      child: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: AppBar(
          backgroundColor: CustomColors.backgroundColor,
          toolbarHeight: height,
          automaticallyImplyLeading: false,
          leading: showBackButton
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_outlined,
                      size: 24, color: Colors.black),
                  onPressed: onBackTap ?? () => Navigator.pop(context),
                )
              : null,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
          actions: [
            IconButton(
              icon: const FaIcon(
                FontAwesomeIcons.bell,
                color: CustomColors.grey,
                size: 20,
              ),
              onPressed: onNotificationTap,
            ),
            const SizedBox(width: 11),
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: GestureDetector(
                onTap: onProfileTap,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey[200],
                  child: Icon(
                    Icons.person_outline,
                    size: 20,
                    color: CustomColors.grey.withOpacity(0.6),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
