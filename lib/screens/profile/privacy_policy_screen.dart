import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const _sections = [
    (
      '1. Types of data we collect',
      'We collect information you provide directly, such as your name, email address, '
          'phone number, and academic records including grades and task data. We may also '
          'collect usage data to improve the EduTrack experience.',
    ),
    (
      '2. Use of your personal data',
      'Your personal data is used to provide and improve EduTrack services, including '
          'grade tracking, task management, and personalized notifications. We do not sell '
          'your personal information to third parties.',
    ),
    (
      '3. Disclosure of your personal data',
      'We may share data with service providers who assist in operating the app, or when '
          'required by law. We implement appropriate security measures to protect your '
          'information against unauthorized access.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Privacy Policy'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Last updated: May 2026',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 20),
          ..._sections.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.$1,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.$2,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      height: 1.6,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
