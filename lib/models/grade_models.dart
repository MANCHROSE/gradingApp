class GradeEntry {
  const GradeEntry({
    required this.title,
    required this.week,
    required this.score,
    required this.maxScore,
  });

  final String title;
  final String week;
  final int score;
  final int maxScore;

  String get scoreText => '$score/$maxScore';
}

class GradeSection {
  const GradeSection({
    required this.title,
    required this.entries,
  });

  final String title;
  final List<GradeEntry> entries;

  double get average {
    if (entries.isEmpty) return 0;
    final total = entries.fold<int>(0, (sum, e) => sum + e.score);
    return total / entries.length;
  }

  int get maxScore => entries.isNotEmpty ? entries.first.maxScore : 100;
}

class SubjectGrade {
  const SubjectGrade({
    required this.code,
    required this.name,
    required this.gpa,
    required this.examScore,
    required this.quizScore,
    required this.activityScore,
    required this.projectScore,
    this.professor,
    this.sections = const [],
  });

  final String code;
  final String name;
  final String gpa;
  final int examScore;
  final int quizScore;
  final int activityScore;
  final int projectScore;
  final String? professor;
  final List<GradeSection> sections;
}

class RecentActivity {
  const RecentActivity({
    required this.subject,
    required this.type,
    required this.timeAgo,
    required this.score,
  });

  final String subject;
  final String type;
  final String timeAgo;
  final String score;
}
