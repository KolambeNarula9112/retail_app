import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Effective Date: [Insert Date]",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 10),
            Text(
              'Retailopaedia ("we", "our", or "us") respects your privacy and is committed to protecting your personal information. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our platform. By accessing or using Retailopaedia, you agree to this Privacy Policy.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("1. Information We Collect"),
            _buildBulletPoint(
                "Personal Information: Name, email address, contact details, and other details provided during account creation."),
            _buildBulletPoint("Usage Data: Pages visited, time spent on pages, and interactions."),
            _buildBulletPoint("Device Information: IP address, browser type, and operating system."),
            const SizedBox(height: 20),
            _buildSectionTitle("2. How We Use Your Information"),
            _buildBulletPoint("Provide and improve our platform and services."),
            _buildBulletPoint("Personalize user experience and deliver relevant content."),
            _buildBulletPoint("Communicate with you about updates, promotions, and news."),
            _buildBulletPoint("Analyze usage patterns and improve platform performance."),
            const SizedBox(height: 20),
            _buildSectionTitle("3. Sharing Your Information"),
            _buildBulletPoint("We do not sell your personal information."),
            _buildBulletPoint("We may share information with service providers who assist in operating our platform."),
            _buildBulletPoint("As required by law or to comply with legal processes."),
            _buildBulletPoint("To protect rights, privacy, safety, or property."),
            const SizedBox(height: 20),
            _buildSectionTitle("4. Data Security"),
            Text(
              "We implement industry-standard measures to secure your information. However, no system can guarantee complete security. Use our platform at your own risk.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("5. Your Rights"),
            _buildBulletPoint("Access, update, or delete your personal information."),
            _buildBulletPoint("Opt-out of promotional communications."),
            Text(
              "For requests, contact us at [Insert Contact Email].",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("6. Cookies and Tracking Technologies"),
            Text(
              "We use cookies to enhance your experience and analyze site traffic. You can adjust your cookie preferences in your browser settings.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("7. Changes to This Policy"),
            Text(
              "We may update this Privacy Policy. Changes will be posted on this page with the updated effective date.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("Contact Us"),
            Text(
              "If you have questions or concerns about this Privacy Policy, contact us at Example@Retail.me.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.black),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "• ",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
