import 'package:flutter/material.dart';
import '../../data/tasks/i_tasks_repository.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({
    super.key,
    required this.tasksRepository,
  });

  final ITasksRepository tasksRepository;

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  late final Future<List<String>> _tasksFuture;

  @override
  void initState() {
    super.initState();
    _tasksFuture = widget.tasksRepository.getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: FutureBuilder<List<String>>(
        future: _tasksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final tasks = snapshot.data ?? const <String>[];
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks'));
          }

          return ListView.separated(
            itemCount: tasks.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (_, i) => ListTile(title: Text(tasks[i])),
          );
        },
      ),
    );
  }
}
