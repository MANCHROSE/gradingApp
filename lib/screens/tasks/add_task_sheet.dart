import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/models/task_item.dart';
import 'package:my_gradeapp/models/task_type.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:provider/provider.dart';

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({
    super.key,
    this.editTask,
  });

  final TaskItem? editTask;

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _subjectController;
  late TaskType _type;
  late DateTime _dueDate;

  @override
  void initState() {
    super.initState();
    final edit = widget.editTask;
    _nameController = TextEditingController(text: edit?.name ?? '');
    _subjectController = TextEditingController(text: edit?.subject ?? '');
    _type = edit?.type ?? TaskType.exam;
    _dueDate = edit?.dueDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _subjectController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final subject = _subjectController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a task name')),
      );
      return;
    }
    if (subject.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a subject')),
      );
      return;
    }

    final state = context.read<AppState>();
    if (widget.editTask != null) {
      state.updateTask(
        widget.editTask!.copyWith(
          name: name,
          subject: subject,
          type: _type,
          dueDate: _dueDate,
        ),
      );
    } else {
      state.addTask(
        name: name,
        subject: subject,
        type: _type,
        dueDate: _dueDate,
      );
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.editTask != null ? 'Edit Task' : 'Add New Task',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Task name',
                  hintText: 'Enter task name',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _subjectController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  hintText: 'Enter subject',
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Type',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: TaskType.values.map((type) {
                  final selected = _type == type;
                  return FilterChip(
                    label: Text(type.label),
                    selected: selected,
                    onSelected: (_) => setState(() => _type = type),
                    selectedColor: type.color,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.textSecondary,
                      fontSize: 13,
                    ),
                    showCheckmark: false,
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              const Text(
                'Due date',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat('EEEE, MMMM d, yyyy').format(_dueDate),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: Theme.of(context).colorScheme.copyWith(
                          primary: AppColors.primary,
                          onPrimary: Colors.white,
                        ),
                  ),
                  child: CalendarDatePicker(
                    initialDate: _dueDate,
                    firstDate: DateTime(2020, 1, 1),
                    lastDate: DateTime(2035, 12, 31),
                    currentDate: DateTime.now(),
                    onDateChanged: (date) => setState(() => _dueDate = date),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                child: Text(
                  widget.editTask != null ? 'SAVE TASK' : 'ADD TASK',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
