abstract interface class ITasksRepository {
  Future<List<String>> getTasks();
}
