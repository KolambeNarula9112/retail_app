import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CustomColors.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Notification',
          style: Theme.of(context).textTheme.displayLarge,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New',
              style: Theme.of(context).textTheme.displayMedium!.copyWith(color: CustomColors.grey),
            ),
            const SizedBox(height: 16),
            const NotificationTile(
              imageUrl: 'https://placehold.co/60x60/png',
              title: 'Do You Know Raza Beig',
              subtitle: 'People',
            ),
            const NotificationTile(
              imageUrl: 'https://placehold.co/60x60/png',
              title: 'Splash',
              subtitle: 'Brands',
              isTextLogo: true,
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final bool isTextLogo;

  const NotificationTile({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.isTextLogo = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundImage: NetworkImage(imageUrl),
        backgroundColor: CustomColors.grey.withOpacity(0.2),
        radius: 25,
      ),
      title: Text(title, style: Theme.of(context).textTheme.displayMedium!.copyWith(fontWeight: FontWeight.w400)),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.grey)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      minVerticalPadding: 16,
    );
  }
}
