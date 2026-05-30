import 'dart:convert';

import 'package:my_gradeapp/models/task_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskStorage {
  TaskStorage._();

  static const _tasksKey = 'edutrack_tasks';
  static const _idCounterKey = 'edutrack_task_id_counter';

  static Future<({List<TaskItem> tasks, int idCounter})> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_tasksKey);
    final idCounter = prefs.getInt(_idCounterKey) ?? 0;

    if (raw == null || raw.isEmpty) {
      return (tasks: <TaskItem>[], idCounter: idCounter);
    }

    try {
      final list = jsonDecode(raw) as List<dynamic>;
      final tasks = list
          .map((e) => TaskItem.fromJson(e as Map<String, dynamic>))
          .toList();
      return (tasks: tasks, idCounter: idCounter);
    } catch (_) {
      return (tasks: <TaskItem>[], idCounter: idCounter);
    }
  }

  static Future<void> save(List<TaskItem> tasks, int idCounter) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await prefs.setString(_tasksKey, encoded);
    await prefs.setInt(_idCounterKey, idCounter);
  }
}
