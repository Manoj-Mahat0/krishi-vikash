import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme/app_colors.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Terms & Conditions',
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
              'Agreement to Terms',
              'By accessing and using Krishi Vikas application, you accept and agree to be bound by the terms and provision of this agreement. If you do not agree to abide by the above, please do not use this service.',
            ),
            _buildSection(
              2,
              'Use License',
              'Permission is granted to temporarily download one copy of the materials on Krishi Vikas application for personal, non-commercial transitory viewing only. This is the grant of a license, not a transfer of title, and under this license you may not:\n\n'
              '• Modify or copy the materials\n'
              '• Use the materials for any commercial purpose\n'
              '• Attempt to reverse engineer any software contained in the application\n'
              '• Remove any copyright or other proprietary notations from the materials',
            ),
            _buildSection(
              3,
              'User Account',
              'When you create an account with us, you must provide information that is accurate, complete, and current at all times. Failure to do so constitutes a breach of the Terms, which may result in immediate termination of your account.\n\n'
              'You are responsible for safeguarding the password that you use to access the Service and for any activities or actions under your password.',
            ),
            _buildSection(
              4,
              'Products and Services',
              'All products and services are subject to availability. We reserve the right to discontinue any product or service at any time. Prices for our products are subject to change without notice.\n\n'
              'We reserve the right to refuse any order you place with us. We may, in our sole discretion, limit or cancel quantities purchased per person, per household or per order.',
            ),
            _buildSection(
              5,
              'Accuracy of Information',
              'We are not responsible if information made available on this application is not accurate, complete or current. The material on this application is provided for general information only and should not be relied upon or used as the sole basis for making decisions.',
            ),
            _buildSection(
              6,
              'Prohibited Uses',
              'You may not use our application:\n\n'
              '• For any unlawful purpose or to solicit others to perform unlawful acts\n'
              '• To violate any international, federal, provincial or state regulations, rules, laws, or local ordinances\n'
              '• To infringe upon or violate our intellectual property rights or the intellectual property rights of others\n'
              '• To harass, abuse, insult, harm, defame, slander, disparage, intimidate, or discriminate\n'
              '• To submit false or misleading information',
            ),
            _buildSection(
              7,
              'Limitation of Liability',
              'In no event shall Krishi Vikas or its suppliers be liable for any damages (including, without limitation, damages for loss of data or profit, or due to business interruption) arising out of the use or inability to use the materials on Krishi Vikas application.',
            ),
            _buildSection(
              8,
              'Governing Law',
              'These terms and conditions are governed by and construed in accordance with the laws of India and you irrevocably submit to the exclusive jurisdiction of the courts in that location.',
            ),
            _buildSection(
              9,
              'Changes to Terms',
              'We reserve the right, at our sole discretion, to modify or replace these Terms at any time. What constitutes a material change will be determined at our sole discretion. By continuing to access or use our Service after those revisions become effective, you agree to be bound by the revised terms.',
            ),
            _buildSection(
              10,
              'Contact Information',
              'If you have any questions about these Terms, please contact us at:\n\n'
              'Email: support@krishivikas.com\n'
              'Phone: +91-XXXXXXXXXX\n'
              'Address: [Your Company Address]',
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
    ).animate(delay: (200 + index * 50).ms).fadeIn().slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad);
  }
}
