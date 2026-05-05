import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;

  const TaskItem({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 20, vertical: 14),
          child: Row(
            children: [
              // Чекбокс
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.grey.shade300, width: 2),
                ),
              ),
              const SizedBox(width: 16),
              // Назва та час
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title,
                        style: const TextStyle(fontSize: 16)),
                    if (task.time != null)
                      Row(children: [
                        Icon(Icons.access_time,
                            size: 14,
                            color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Text(task.time!,
                            style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade500)),
                      ]),
                  ],
                ),
              ),
              // Крапка пріоритету
              if (!task.isCompleted)
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: task.priorityColor,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
        Divider(height: 1, color: Colors.grey.shade200),
      ],
    );
  }
}
