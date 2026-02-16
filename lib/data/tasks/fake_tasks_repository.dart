import 'i_tasks_repository.dart';

class FakeTasksRepository implements ITasksRepository {
  @override
  Future<List<String>> getTasks() async {
    return ['FAKE: Task A', 'FAKE: Task B', 'FAKE: Task C'];
  }
}
