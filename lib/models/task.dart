import 'package:flutter/material.dart';

class Task {
  final String title;
  final String? time;
  final Color priorityColor;
  final bool isCompleted;

  const Task({
    required this.title,
    this.time,
    required this.priorityColor,
    this.isCompleted = false,
  });
}
