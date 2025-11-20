// lib/providers/task_provider.dart
import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

class TaskProvider with ChangeNotifier {
  final List<Task> _tasks = [
    // Data awal untuk contoh
    Task(
      id: 't1',
      title: 'Review materi UTS Pemrograman Mobile',
      description: 'Fokus pada layouting dan state management',
      priority: Priority.high,
    ),
    Task(
      id: 't2',
      title: 'Olahraga Pagi',
      description: 'Lari selama 30 menit',
      priority: Priority.normal,
    ),
  ];

  List<Task> get tasks => [..._tasks];
  List<Task> get incompleteTasks => _tasks.where((task) => !task.isDone).toList();
  List<Task> get allTasks => [..._tasks];

  // Getter baru untuk menghitung persentase penyelesaian
  double get completionPercentage {
    if (allTasks.isEmpty) {
      return 0.0;
    }
    final completedTasksCount = allTasks.where((task) => task.isDone).length;
    return completedTasksCount / allTasks.length;
  }

  // --- METHOD INI YANG DIUBAH ---
  void addTask({
    required String title,
    String description = '',
    Priority priority = Priority.normal,
  }) {
    final newTask = Task(
      // ID dibuat di sini, bukan di screen
      id: DateTime.now().toString(), 
      title: title,
      description: description,
      priority: priority,
    );
    _tasks.add(newTask);
    notifyListeners();
  }

  void toggleTaskStatus(String taskId) {
    final taskIndex = _tasks.indexWhere((task) => task.id == taskId);
    if (taskIndex >= 0) {
      _tasks[taskIndex].isDone = !_tasks[taskIndex].isDone;
      notifyListeners();
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }
}