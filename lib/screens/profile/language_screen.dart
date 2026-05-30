import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:provider/provider.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  static const suggested = ['English (US)', 'English (UK)'];
  static const others = [
    'Mandarin',
    'Hindi',
    'Spanish',
    'French',
    'Arabic',
    'Russian',
    'Indonesia',
    'Vietnamese',
  ];

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<AppState>().selectedLanguage;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Language'),
      ),
      body: ListView(
        children: [
          _buildSection(context, 'Suggested', suggested, selected),
          _buildSection(context, 'Others', others, selected),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    List<String> languages,
    String selected,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.navy,
            ),
          ),
        ),
        ...languages.map(
          (lang) => RadioListTile<String>(
            title: Text(lang, style: const TextStyle(color: AppColors.navy)),
            value: lang,
            groupValue: selected,
            activeColor: AppColors.primary,
            onChanged: (v) {
              if (v != null) {
                context.read<AppState>().setLanguage(v);
              }
            },
          ),
        ),
      ],
    );
  }
}
