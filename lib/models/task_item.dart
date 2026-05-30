import 'package:my_gradeapp/models/task_type.dart';

class TaskItem {
  TaskItem({
    required this.id,
    required this.name,
    required this.subject,
    required this.type,
    required this.dueDate,
    this.isDone = false,
    this.score,
  });

  final String id;
  String name;
  String subject;
  TaskType type;
  DateTime dueDate;
  bool isDone;
  String? score;

  TaskItem copyWith({
    String? name,
    String? subject,
    TaskType? type,
    DateTime? dueDate,
    bool? isDone,
    String? score,
  }) {
    return TaskItem(
      id: id,
      name: name ?? this.name,
      subject: subject ?? this.subject,
      type: type ?? this.type,
      dueDate: dueDate ?? this.dueDate,
      isDone: isDone ?? this.isDone,
      score: score ?? this.score,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subject': subject,
        'type': type.name,
        'dueDate': dueDate.toIso8601String(),
        'isDone': isDone,
        'score': score,
      };

  factory TaskItem.fromJson(Map<String, dynamic> json) {
    return TaskItem(
      id: json['id'] as String,
      name: json['name'] as String,
      subject: json['subject'] as String,
      type: TaskType.values.byName(json['type'] as String),
      dueDate: DateTime.parse(json['dueDate'] as String),
      isDone: json['isDone'] as bool? ?? false,
      score: json['score'] as String?,
    );
  }
}
