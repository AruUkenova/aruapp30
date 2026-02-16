// import 'package:get_it/get_it.dart';

// import '../data/tasks/i_tasks_repository.dart';
// import '../data/tasks/tasks_repository.dart';

// final getIt = GetIt.instance;

// void setupDependencies() {
//   getIt.registerLazySingleton<ITasksRepository>(() => TasksRepository());
// }

import 'package:get_it/get_it.dart';

import '../data/tasks/i_tasks_repository.dart';
import '../data/tasks/fake_tasks_repository.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<ITasksRepository>(
    () => FakeTasksRepository(),
  );
}
