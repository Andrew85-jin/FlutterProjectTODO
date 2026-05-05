import 'package:flutter/material.dart';
import 'package:lab1_flutter/models/task.dart';
import 'package:lab1_flutter/models/task_list.dart';
import 'package:lab1_flutter/widgets/list_card.dart';
import 'package:lab1_flutter/widgets/task_item.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasker',
      theme: ThemeData(
        fontFamily: 'SF Pro Display',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Тестові дані
  static final List<Task> _tasks = [
    Task(title: 'Start making a presentation',
        priorityColor: Colors.green),
    Task(title: 'Pay for rent', time: '7:00 pm',
        priorityColor: Colors.purple),
    Task(title: 'Buy a milk',
        priorityColor: Colors.red),
    Task(title: "Don't forget to pick up Mickael from school",
        priorityColor: Colors.blue),
    Task(title: 'Buy a chocolate for Charlotte',
        priorityColor: Colors.red),
  ];

  static final List<TaskList> _lists = [
    TaskList(name: 'Inbox',
        color: Colors.grey.shade100, tasks: [_tasks[3]]),
    TaskList(name: 'Work',
        color: const Color(0xFF4CD787), tasks: [_tasks[0]]),
    TaskList(name: 'Shopping',
        color: const Color(0xFFEF6B6B),
        tasks: [_tasks[2], _tasks[4]]),
    TaskList(name: 'Family',
        color: const Color(0xFFF5C542), tasks: [_tasks[3]]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Заголовок
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Today',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold)),
                    Icon(Icons.more_horiz,
                        color: Colors.blue.shade400),
                  ],
                ),
              ),
              // Список задач
              ..._tasks.map((t) => TaskItem(task: t)),
              // Заголовок секції Lists
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Text('Lists',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey)),
              ),
              // Картки категорій
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: _lists.map((l) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ListCard(taskList: l),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.white,
        child: Icon(Icons.add, color: Colors.blue.shade400),
      ),
    );
  }
}
