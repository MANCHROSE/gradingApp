import 'package:my_gradeapp/models/grade_models.dart';
import 'package:my_gradeapp/models/user_profile.dart';

class MockData {
  static const double gpa = 1.25;
  static const int subjectCount = 6;
  static UserProfile defaultProfile() => UserProfile(
        fullName: 'Estrella Rosete',
        nickName: 'Estrella',
        email: 'estrella.rosete@email.com',
        phone: '+63 912 345 6789',
        country: 'Philippines',
        gender: 'Female',
        address: '123 University Ave, Manila',
      );

  static List<RecentActivity> recentActivities = const [
    RecentActivity(
      subject: 'Math 102 - Midterm',
      type: 'Exam',
      timeAgo: 'Submitted 2 days ago',
      score: '92',
    ),
    RecentActivity(
      subject: 'ITP102 - Quiz 3',
      type: 'Quiz',
      timeAgo: 'Submitted 4 days ago',
      score: '88',
    ),
    RecentActivity(
      subject: 'CS 201 - Lab Activity',
      type: 'Activity',
      timeAgo: 'Submitted 1 week ago',
      score: '95',
    ),
    RecentActivity(
      subject: 'English 101 - Essay',
      type: 'Activity',
      timeAgo: 'Submitted 1 week ago',
      score: '90',
    ),
  ];

  static List<SubjectGrade> subjectsGrades = [
    SubjectGrade(
      code: 'PROG1',
      name: 'Program 1',
      gpa: '1.25',
      examScore: 88,
      quizScore: 92,
      activityScore: 85,
      projectScore: 90,
      professor: 'Prof. Garcia',
      sections: _cs201Sections(),
    ),
    SubjectGrade(
      code: 'ITP102',
      name: 'ITP102',
      gpa: '1.50',
      examScore: 86,
      quizScore: 91,
      activityScore: 78,
      projectScore: 82,
      professor: 'Prof. Reyes',
      sections: _itpSections(),
    ),
    SubjectGrade(
      code: 'MATH102',
      name: 'Math 102',
      gpa: '1.75',
      examScore: 84,
      quizScore: 88,
      activityScore: 80,
      projectScore: 86,
      professor: 'Prof. Lim',
    ),
    SubjectGrade(
      code: 'CS201',
      name: 'CS 201 - Data Structures',
      gpa: '1.25',
      examScore: 90,
      quizScore: 85,
      activityScore: 88,
      projectScore: 92,
      professor: 'Prof. Sanjay',
      sections: _cs201Sections(),
    ),
    SubjectGrade(
      code: 'ENG101',
      name: 'English 101',
      gpa: '2.00',
      examScore: 82,
      quizScore: 86,
      activityScore: 90,
      projectScore: 88,
      professor: 'Prof. Cruz',
    ),
    SubjectGrade(
      code: 'PE101',
      name: 'PE 101',
      gpa: '1.00',
      examScore: 95,
      quizScore: 98,
      activityScore: 96,
      projectScore: 94,
      professor: 'Prof. Santos',
    ),
  ];

  static List<GradeSection> _cs201Sections() => [
        GradeSection(
          title: 'Quizzes',
          entries: const [
            GradeEntry(title: 'Quiz 1 - Data Algo.', week: 'Week 2', score: 80, maxScore: 100),
            GradeEntry(title: 'Quiz 2 - Sorting', week: 'Week 4', score: 90, maxScore: 100),
            GradeEntry(title: 'Quiz 3 - Trees', week: 'Week 6', score: 85, maxScore: 100),
          ],
        ),
        GradeSection(
          title: 'Exams',
          entries: const [
            GradeEntry(title: 'Midterm Exam', week: 'Week 8', score: 88, maxScore: 100),
            GradeEntry(title: 'Prelim Exam', week: 'Week 4', score: 92, maxScore: 100),
          ],
        ),
        GradeSection(
          title: 'Activity',
          entries: const [
            GradeEntry(title: 'Lab 1 - Linked List', week: 'Week 3', score: 95, maxScore: 100),
            GradeEntry(title: 'Lab 2 - Stack/Queue', week: 'Week 5', score: 90, maxScore: 100),
          ],
        ),
      ];

  static List<GradeSection> _itpSections() => [
        GradeSection(
          title: 'Quizzes',
          entries: const [
            GradeEntry(title: 'Quiz 1', week: 'Week 1', score: 85, maxScore: 100),
            GradeEntry(title: 'Quiz 2', week: 'Week 3', score: 88, maxScore: 100),
          ],
        ),
        GradeSection(
          title: 'Exams',
          entries: const [
            GradeEntry(title: 'Midterm', week: 'Week 7', score: 86, maxScore: 100),
          ],
        ),
        GradeSection(
          title: 'Activity',
          entries: const [
            GradeEntry(title: 'Project Phase 1', week: 'Week 5', score: 78, maxScore: 100),
          ],
        ),
      ];
}
