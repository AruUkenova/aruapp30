import 'i_tasks_repository.dart';

class TasksRepository implements ITasksRepository {
  @override
  Future<List<String>> getTasks() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return ['Buy milk', 'Do homework', 'Read book'];
  }
}
