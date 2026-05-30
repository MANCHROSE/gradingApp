import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';

enum TaskType { exam, quiz, activity, project }

extension TaskTypeX on TaskType {
  String get label {
    switch (this) {
      case TaskType.exam:
        return 'Exam';
      case TaskType.quiz:
        return 'Quiz';
      case TaskType.activity:
        return 'Activity';
      case TaskType.project:
        return 'Project';
    }
  }

  Color get color {
    switch (this) {
      case TaskType.exam:
        return AppColors.examBadge;
      case TaskType.quiz:
        return AppColors.quizBadge;
      case TaskType.activity:
        return AppColors.activityBadge;
      case TaskType.project:
        return AppColors.projectBadge;
    }
  }
}
