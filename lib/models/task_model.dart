// lib/models/task_model.dart
class Task {
  final String id;
  final String title;
  final String description;
  final Priority priority;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.priority = Priority.normal,
    this.isDone = false,
  });
}

enum Priority { low, normal, high }