import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Privacy Policy',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Last updated: ${DateTime.now().year}',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Introduction',
              'Welcome to Krishi Vikas. We respect your privacy and are committed to protecting your personal data. This privacy policy will inform you about how we look after your personal data when you visit our application and tell you about your privacy rights.',
            ),
            _buildSection(
              'Information We Collect',
              'We may collect, use, store and transfer different kinds of personal data about you which we have grouped together as follows:\n\n'
              '• Identity Data: name, username, or similar identifier\n'
              '• Contact Data: email address, phone number, and addresses\n'
              '• Technical Data: internet protocol (IP) address, login data, browser type and version\n'
              '• Usage Data: information about how you use our application',
            ),
            _buildSection(
              'How We Use Your Information',
              'We use your personal data for the following purposes:\n\n'
              '• To register you as a new customer\n'
              '• To process and deliver your orders\n'
              '• To manage your relationship with us\n'
              '• To improve our application and services\n'
              '• To send you marketing communications (with your consent)',
            ),
            _buildSection(
              'Data Security',
              'We have put in place appropriate security measures to prevent your personal data from being accidentally lost, used or accessed in an unauthorized way, altered or disclosed. We limit access to your personal data to those employees, agents, contractors and other third parties who have a business need to know.',
            ),
            _buildSection(
              'Your Legal Rights',
              'Under certain circumstances, you have rights under data protection laws in relation to your personal data, including the right to:\n\n'
              '• Request access to your personal data\n'
              '• Request correction of your personal data\n'
              '• Request erasure of your personal data\n'
              '• Object to processing of your personal data\n'
              '• Request restriction of processing your personal data',
            ),
            _buildSection(
              'Contact Us',
              'If you have any questions about this privacy policy or our privacy practices, please contact us at:\n\n'
              'Email: support@krishivikas.com\n'
              'Phone: +91-XXXXXXXXXX',
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textPrimary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
