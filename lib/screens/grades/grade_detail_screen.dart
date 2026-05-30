import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/models/grade_models.dart';
import 'package:my_gradeapp/widgets/app_card.dart';

class GradeDetailScreen extends StatelessWidget {
  const GradeDetailScreen({super.key, required this.subject});

  final SubjectGrade subject;

  @override
  Widget build(BuildContext context) {
    final sections = subject.sections.isNotEmpty
        ? subject.sections
        : _defaultSections(subject);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Grades'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text(
            subject.name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.navy,
            ),
          ),
          if (subject.professor != null) ...[
            const SizedBox(height: 4),
            Text(
              subject.professor!,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
          const SizedBox(height: 20),
          ...sections.map((section) => _SectionBlock(section: section)),
        ],
      ),
    );
  }

  List<GradeSection> _defaultSections(SubjectGrade s) {
    return [
      GradeSection(
        title: 'Quizzes',
        entries: [
          GradeEntry(
            title: 'Quiz Average',
            week: 'Overall',
            score: s.quizScore,
            maxScore: 100,
          ),
        ],
      ),
      GradeSection(
        title: 'Exams',
        entries: [
          GradeEntry(
            title: 'Exam Average',
            week: 'Overall',
            score: s.examScore,
            maxScore: 100,
          ),
        ],
      ),
      GradeSection(
        title: 'Activity',
        entries: [
          GradeEntry(
            title: 'Activity Average',
            week: 'Overall',
            score: s.activityScore,
            maxScore: 100,
          ),
        ],
      ),
    ];
  }
}

class _SectionBlock extends StatelessWidget {
  const _SectionBlock({required this.section});

  final GradeSection section;

  @override
  Widget build(BuildContext context) {
    final avg = section.average.round();
    final max = section.maxScore;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 10),
          ...section.entries.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.navy,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            e.week,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      e.scoreText,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${section.title} Average: $avg/$max',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
