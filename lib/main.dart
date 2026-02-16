import 'package:flutter/material.dart';

import 'di/di.dart';
import 'data/tasks/i_tasks_repository.dart';
import 'ui/tasks/tasks_screen.dart';

void main() {
  setupDependencies(); // Шаг 2: подключили DI

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = getIt<ITasksRepository>(); // берём из get_it

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TasksScreen(tasksRepository: repo), // Шаг 1: constructor injection
    );
  }
}
