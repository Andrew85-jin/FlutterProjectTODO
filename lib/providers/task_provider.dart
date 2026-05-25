import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/api_service.dart';

class TaskProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;
  TaskCategory? _selectedCategory; // Фільтр за категорією на головному екрані

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;
  TaskCategory? get selectedCategory => _selectedCategory;

  // Задачі, відфільтровані за обраною категорією
  List<Task> get filteredTasks {
    if (_selectedCategory == null) {
      return _tasks;
    }
    return _tasks.where((task) => task.category == _selectedCategory).toList();
  }

  // Кількість задач для конкретної категорії
  int getTaskCountForCategory(TaskCategory category) {
    return _tasks.where((task) => task.category == category).length;
  }

  void selectCategory(TaskCategory? category) {
    if (_selectedCategory == category) {
      _selectedCategory = null; // Якщо тапнули повторно — скидаємо фільтр
    } else {
      _selectedCategory = category;
    }
    notifyListeners();
  }

  Future<void> loadTodos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _apiService.getTodos();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addTask(String title, {required TaskPriority priority, required TaskCategory category}) {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch, // Тимчасовий унікальний ID
      title: title,
      priority: priority,
      category: category,
      time: '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
    );
    _tasks.insert(0, newTask);
    notifyListeners();
  }

  void toggleTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) { // Правильна перевірка, що елемент знайдено
      _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
      notifyListeners();
    }
  }

  void deleteTask(Task task) {
    _tasks.removeWhere((t) => t.id == task.id);
    notifyListeners();
  }
}