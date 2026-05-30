import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/data/mock_data.dart';
import 'package:my_gradeapp/models/grade_models.dart';
import 'package:my_gradeapp/screens/grades/grade_detail_screen.dart';
import 'package:my_gradeapp/widgets/app_card.dart';
import 'package:my_gradeapp/widgets/stat_card.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  int _categoryIndex = 0;

  static const _categories = ['Exams', 'Quizzes', 'Activities'];

  @override
  Widget build(BuildContext context) {
    final subjects = MockData.subjectsGrades;
    final examAvg = _avg(subjects.map((s) => s.examScore));
    final quizAvg = _avg(subjects.map((s) => s.quizScore));
    final activityAvg = _avg(subjects.map((s) => s.activityScore));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: Text(
                'My Grades',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                '2nd Semester · 6 Subjects',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  StatCard(value: '$examAvg', label: 'Exams', compact: true),
                  const SizedBox(width: 10),
                  StatCard(value: '$quizAvg', label: 'Quizzes', compact: true),
                  const SizedBox(width: 10),
                  StatCard(
                    value: '$activityAvg',
                    label: 'Activities',
                    compact: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: List.generate(_categories.length, (i) {
                  final selected = _categoryIndex == i;
                  return Padding(
                    padding: EdgeInsets.only(right: i < 2 ? 8 : 0),
                    child: FilterChip(
                      label: Text(_categories[i]),
                      selected: selected,
                      onSelected: (_) => setState(() => _categoryIndex = i),
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                      backgroundColor: AppColors.surface,
                      side: const BorderSide(color: AppColors.border),
                      showCheckmark: false,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                itemCount: subjects.length,
                itemBuilder: (context, index) {
                  final subject = subjects[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _SubjectGradeCard(
                      subject: subject,
                      highlightIndex: _categoryIndex,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                GradeDetailScreen(subject: subject),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _avg(Iterable<int> values) {
    final list = values.toList();
    if (list.isEmpty) return 0;
    return (list.reduce((a, b) => a + b) / list.length).round();
  }
}

class _SubjectGradeCard extends StatelessWidget {
  const _SubjectGradeCard({
    required this.subject,
    required this.highlightIndex,
    required this.onTap,
  });

  final SubjectGrade subject;
  final int highlightIndex;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scores = [
      ('Exam', subject.examScore),
      ('Quiz', subject.quizScore),
      ('Activity', subject.activityScore),
      ('Project', subject.projectScore),
    ];

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  subject.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.navy,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  subject.gpa,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: scores.asMap().entries.map((entry) {
              final highlighted = entry.key == highlightIndex ||
                  (highlightIndex == 2 && entry.key == 2);
              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: entry.key < 3 ? 6 : 0),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: highlighted
                        ? AppColors.navy
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: highlighted ? AppColors.navy : AppColors.border,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${entry.value.$2}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: highlighted
                              ? Colors.white
                              : AppColors.navy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        entry.value.$1,
                        style: TextStyle(
                          fontSize: 10,
                          color: highlighted
                              ? Colors.white70
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
