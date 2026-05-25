import 'package:flutter/material.dart';
import '../models/task.dart';

class ListCard extends StatelessWidget {
  final TaskCategory category;
  final int taskCount;
  final bool isSelected;
  final VoidCallback onTap;

  const ListCard({
    super.key,
    required this.category,
    required this.taskCount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isInbox = category == TaskCategory.inbox;
    final Color textColor = isInbox ? Colors.black87 : Colors.white;
    final Color subtitleColor = isInbox ? Colors.black45 : Colors.white70;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16), // Трохи зменшили падінг для десктопної сітки
        decoration: BoxDecoration(
          color: category.color,
          borderRadius: BorderRadius.circular(20),
          border: isSelected
              ? Border.all(color: Colors.blue.shade600, width: 3)
              : isInbox ? Border.all(color: Colors.grey.shade300, width: 1) : null,
          boxShadow: [
            BoxShadow(
              color: category.color.withOpacity(isInbox ? 0.05 : 0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              _getCategoryIcon(category),
              color: isInbox ? Colors.blue.shade400 : Colors.white,
              size: 26,
            ),
            // Загортаємо в Expanded, щоб нижня частина адаптувалася під доступну висоту
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end, // Притискає тексти до низу картки
                children: [
                  Text(
                    category.label,
                    maxLines: 1, // Захист від переносу тексту на два рядки
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16, // Оптимальний розмір
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$taskCount task${taskCount == 1 ? "" : "s"}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: subtitleColor,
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

  IconData _getCategoryIcon(TaskCategory category) {
    switch (category) {
      case TaskCategory.inbox: return Icons.all_inbox_rounded;
      case TaskCategory.work: return Icons.work_outline_rounded;
      case TaskCategory.shopping: return Icons.shopping_bag_outlined;
      case TaskCategory.family: return Icons.home_work_outlined;
    }
  }
}