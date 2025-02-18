import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Term & Conditions'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21.0),
        child: ListView(
          children: [
            Text('Effective Date: [Insert Date]',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black)),
            const SizedBox(height: 10),
            Text(
                'Welcome to Retailopaedia! By using our platform, you agree to these Terms and Conditions. If you do not agree, please refrain from using our platform.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black)),
            const SizedBox(height: 20),
            _buildSection(context, '1. Use of the Platform', [
              'You must be at least 18 years old to use Retailopaedia.',
              'You agree to provide accurate and complete information when creating an account.',
              'You are responsible for maintaining the confidentiality of your account credentials.',
            ]),
            _buildSection(context, '2. Intellectual Property', [
              'All content on Retailopaedia, including text, graphics, logos, and data, is our intellectual property or licensed to us.',
              'You may not reproduce, distribute, or modify any content without prior written consent.',
            ]),
            _buildSection(context, '3. User-Generated Content', [
              'By submitting content to Retailopaedia, you grant us a non-exclusive, royalty-free, perpetual license to use, reproduce, and display your content.',
              'You warrant that your content does not infringe on third-party rights.',
            ]),
            _buildSection(context, '4. Prohibited Activities', [
              'Use the platform for unlawful purposes.',
              'Upload malicious software or disrupt the platform’s functionality.',
              'Misrepresent your identity or affiliation.',
            ]),
            _buildSection(context, '5. Disclaimer of Warranties', [
              'Retailopaedia is provided "as is." We make no warranties about the accuracy, completeness, or reliability of the content.',
            ]),
            _buildSection(context, '6. Limitation of Liability', [
              'We are not liable for any direct, indirect, or consequential damages resulting from your use of the platform.',
            ]),
            _buildSection(context, '7. Governing Law', [
              'These Terms are governed by the laws of [Insert Jurisdiction]. Any disputes will be resolved in the courts of [Insert Jurisdiction].',
            ]),
            _buildSection(context, '8. Changes to These Terms', [
              'We may update these Terms from time to time. Changes will be effective immediately upon posting.',
            ]),
            _buildSection(context, 'Contact Us', [
              'For questions about these Terms, contact us at [Insert Contact Email].',
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<String> points) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.black)),
        ...points.map((point) => Padding(
              padding: const EdgeInsets.only(top: 5, left: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(fontSize: 14, color: Colors.black)),
                  Expanded(
                      child: Text(point, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black))),
                ],
              ),
            )),
      ],
    );
  }
}
