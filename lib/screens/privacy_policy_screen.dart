import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Privacy Policy',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Last updated: ${DateTime.now().year}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryGreen,
                ),
              ),
            ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1),
            const SizedBox(height: 32),
            _buildSection(
              1,
              'Introduction',
              'Welcome to Krishi Vikas. We respect your privacy and are committed to protecting your personal data. This privacy policy will inform you about how we look after your personal data when you visit our application and tell you about your privacy rights.',
            ),
            _buildSection(
              2,
              'Information We Collect',
              'We may collect, use, store and transfer different kinds of personal data about you which we have grouped together as follows:\n\n'
              '• Identity Data: name, username, or similar identifier\n'
              '• Contact Data: email address, phone number, and addresses\n'
              '• Technical Data: internet protocol (IP) address, login data, browser type and version\n'
              '• Usage Data: information about how you use our application',
            ),
            _buildSection(
              3,
              'How We Use Your Information',
              'We use your personal data for the following purposes:\n\n'
              '• To register you as a new customer\n'
              '• To process and deliver your orders\n'
              '• To manage your relationship with us\n'
              '• To improve our application and services\n'
              '• To send you marketing communications (with your consent)',
            ),
            _buildSection(
              4,
              'Data Security',
              'We have put in place appropriate security measures to prevent your personal data from being accidentally lost, used or accessed in an unauthorized way, altered or disclosed. We limit access to your personal data to those employees, agents, contractors and other third parties who have a business need to know.',
            ),
            _buildSection(
              5,
              'Your Legal Rights',
              'Under certain circumstances, you have rights under data protection laws in relation to your personal data, including the right to:\n\n'
              '• Request access to your personal data\n'
              '• Request correction of your personal data\n'
              '• Request erasure of your personal data\n'
              '• Object to processing of your personal data\n'
              '• Request restriction of processing your personal data',
            ),
            _buildSection(
              6,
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

  Widget _buildSection(int index, String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.primaryGreen,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$index',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.textSecondary,
              height: 1.6,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ).animate(delay: (200 + index * 100).ms).fadeIn().slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad);
  }
}
