import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/models/task_item.dart';
import 'package:my_gradeapp/models/task_type.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:my_gradeapp/screens/tasks/add_task_sheet.dart';
import 'package:my_gradeapp/widgets/app_card.dart';
import 'package:my_gradeapp/widgets/task_type_badge.dart';
import 'package:provider/provider.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  int _filterIndex = 0;

  static const _filters = ['All', 'Exam', 'Quiz', 'Activity'];

  TaskType? get _filterType {
    switch (_filterIndex) {
      case 1:
        return TaskType.exam;
      case 2:
        return TaskType.quiz;
      case 3:
        return TaskType.activity;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    var tasks = List<TaskItem>.from(state.tasks);

    if (_filterType != null) {
      tasks = tasks.where((t) => t.type == _filterType).toList();
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekEnd = today.add(const Duration(days: 7));

    final todayTasks = tasks.where((t) {
      final d = DateTime(t.dueDate.year, t.dueDate.month, t.dueDate.day);
      return !t.isDone && d == today;
    }).toList();

    final weekTasks = tasks.where((t) {
      final d = DateTime(t.dueDate.year, t.dueDate.month, t.dueDate.day);
      return !t.isDone && d.isAfter(today) && !d.isAfter(weekEnd);
    }).toList();

    final doneTasks = tasks.where((t) => t.isDone).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTask(context),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Tasks',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  Text(
                    '${state.remainingTasks} Remaining · ${state.doneTasks} Done',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: List.generate(_filters.length, (i) {
                  final selected = _filterIndex == i;
                  return Padding(
                    padding: EdgeInsets.only(right: i < 3 ? 8 : 0),
                    child: ChoiceChip(
                      label: Text(_filters[i]),
                      selected: selected,
                      onSelected: (_) => setState(() => _filterIndex = i),
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppColors.textSecondary,
                        fontSize: 13,
                      ),
                      backgroundColor: AppColors.surface,
                      side: const BorderSide(color: AppColors.border),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 80),
                children: [
                  if (todayTasks.isNotEmpty) ...[
                    _sectionHeader('Today'),
                    ...todayTasks.map((t) => _taskTile(context, t)),
                  ],
                  if (weekTasks.isNotEmpty) ...[
                    _sectionHeader('This Week'),
                    ...weekTasks.map((t) => _taskTile(context, t)),
                  ],
                  if (doneTasks.isNotEmpty) ...[
                    _sectionHeader('Completed'),
                    ...doneTasks.map((t) => _taskTile(context, t)),
                  ],
                  if (todayTasks.isEmpty &&
                      weekTasks.isEmpty &&
                      doneTasks.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Text(
                          'No tasks yet. Tap + to add one.',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
          color: AppColors.navy,
        ),
      ),
    );
  }

  Widget _taskTile(BuildContext context, TaskItem task) {
    final state = context.read<AppState>();
    final dateStr = DateFormat('MMM d').format(task.dueDate);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Checkbox(
              value: task.isDone,
              activeColor: AppColors.primary,
              onChanged: (_) => state.toggleTaskDone(task.id),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.navy,
                      decoration:
                          task.isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        task.subject,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      TaskTypeBadge(type: task.type),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  dateStr,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (task.score != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    task.score!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, size: 20),
              onSelected: (value) {
                if (value == 'edit') {
                  _showAddTask(context, editTask: task);
                } else if (value == 'delete') {
                  _confirmDelete(context, task);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddTask(BuildContext context, {TaskItem? editTask}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddTaskSheet(editTask: editTask),
    );
  }

  void _confirmDelete(BuildContext context, TaskItem task) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete task?'),
        content: Text('Remove "${task.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppState>().deleteTask(task.id);
              Navigator.pop(ctx);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
