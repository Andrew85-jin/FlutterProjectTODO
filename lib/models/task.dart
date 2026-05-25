import 'package:flutter/material.dart';

enum TaskPriority {
  none,
  low,
  medium,
  high;

  Color get color {
    switch (this) {
      case TaskPriority.high:
        return const Color(0xFFEF6B6B); // Червоний
      case TaskPriority.medium:
        return const Color(0xFFF5C542); // Жовтий
      case TaskPriority.low:
        return const Color(0xFF4CD787); // Зелений
      case TaskPriority.none:
        return Colors.grey;
    }
  }

  String get label {
    switch (this) {
      case TaskPriority.high:
        return 'Високий';
      case TaskPriority.medium:
        return 'Середній';
      case TaskPriority.low:
        return 'Низький';
      case TaskPriority.none:
        return 'Без пріоритету';
    }
  }
}

enum TaskCategory {
  inbox,
  work,
  shopping,
  family;

  String get label {
    switch (this) {
      case TaskCategory.inbox:
        return 'Inbox';
      case TaskCategory.work:
        return 'Work';
      case TaskCategory.shopping:
        return 'Shopping';
      case TaskCategory.family:
        return 'Family';
    }
  }

  Color get color {
    switch (this) {
      case TaskCategory.inbox:
        return Colors.grey.shade100;
      case TaskCategory.work:
        return const Color(0xFF4CD787);
      case TaskCategory.shopping:
        return const Color(0xFFEF6B6B);
      case TaskCategory.family:
        return const Color(0xFFF5C542);
    }
  }
}

class Task {
  final int id;
  final String title;
  final String? time;
  final TaskPriority priority;
  final TaskCategory category;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    this.time,
    this.priority = TaskPriority.none,
    this.category = TaskCategory.inbox,
    this.isCompleted = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    // Розподіляємо задачі з API по категоріях і пріоритетах
    final id = json['id'] as int;
    TaskCategory category;
    TaskPriority priority;

    if (id % 4 == 0) {
      category = TaskCategory.work;
      priority = TaskPriority.high;
    } else if (id % 4 == 1) {
      category = TaskCategory.shopping;
      priority = TaskPriority.medium;
    } else if (id % 4 == 2) {
      category = TaskCategory.family;
      priority = TaskPriority.low;
    } else {
      category = TaskCategory.inbox;
      priority = TaskPriority.none;
    }

    return Task(
      id: id,
      title: json['title'] as String,
      isCompleted: json['completed'] as bool,
      priority: priority,
      category: category,
    );
  }

  Task copyWith({
    bool? isCompleted,
    TaskPriority? priority,
    TaskCategory? category,
  }) {
    return Task(
      id: id,
      title: title,
      time: time,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}