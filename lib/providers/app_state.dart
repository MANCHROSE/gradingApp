import 'package:flutter/foundation.dart';
import 'package:my_gradeapp/data/mock_data.dart';
import 'package:my_gradeapp/models/task_item.dart';
import 'package:my_gradeapp/models/task_type.dart';
import 'package:my_gradeapp/models/user_profile.dart';
import 'package:my_gradeapp/services/profile_storage.dart';
import 'package:my_gradeapp/services/task_storage.dart';

class AppState extends ChangeNotifier {
  bool isLoggedIn = false;
  bool tasksLoaded = false;
  UserProfile profile = MockData.defaultProfile();
  NotificationSettings notifications = NotificationSettings();
  String selectedLanguage = 'English (UK)';
  List<TaskItem> tasks = [];
  int _taskIdCounter = 0;

  AppState() {
    _init();
  }

  Future<void> _init() async {
    profile = await ProfileStorage.load();
    await loadTasks();
  }

  Future<void> loadTasks() async {
    final stored = await TaskStorage.load();
    tasks = stored.tasks;
    _taskIdCounter = _resolveIdCounter(stored.tasks, stored.idCounter);
    tasksLoaded = true;
    notifyListeners();
  }

  int _resolveIdCounter(List<TaskItem> items, int storedCounter) {
    var maxId = storedCounter;
    for (final task in items) {
      final parsed = int.tryParse(task.id);
      if (parsed != null && parsed > maxId) maxId = parsed;
    }
    return maxId;
  }

  Future<void> _persistTasks() async {
    await TaskStorage.save(tasks, _taskIdCounter);
  }

  Future<void> _persistProfile() async {
    await ProfileStorage.save(profile);
  }

  void login() {
    isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }

  Future<void> updateProfile(UserProfile updated) async {
    profile = updated;
    notifyListeners();
    await _persistProfile();
  }

  Future<void> updateAvatar(String? path) async {
    profile = profile.copyWith(
      avatarUrl: path,
      clearAvatar: path == null,
    );
    notifyListeners();
    await _persistProfile();
  }

  void updateNotification(NotificationSettings settings) {
    notifications = settings;
    notifyListeners();
  }

  void setLanguage(String language) {
    selectedLanguage = language;
    notifyListeners();
  }

  void addTask({
    required String name,
    required String subject,
    required TaskType type,
    required DateTime dueDate,
  }) {
    _taskIdCounter++;
    tasks.add(
      TaskItem(
        id: '$_taskIdCounter',
        name: name,
        subject: subject,
        type: type,
        dueDate: dueDate,
      ),
    );
    notifyListeners();
    _persistTasks();
  }

  void updateTask(TaskItem task) {
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
      notifyListeners();
      _persistTasks();
    }
  }

  void toggleTaskDone(String id) {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      tasks[index].isDone = !tasks[index].isDone;
      notifyListeners();
      _persistTasks();
    }
  }

  void deleteTask(String id) {
    tasks.removeWhere((t) => t.id == id);
    notifyListeners();
    _persistTasks();
  }

  int get remainingTasks => tasks.where((t) => !t.isDone).length;
  int get doneTasks => tasks.where((t) => t.isDone).length;
  int get totalTasks => tasks.length;
  int get examsDue =>
      tasks.where((t) => !t.isDone && t.type == TaskType.exam).length;
}
