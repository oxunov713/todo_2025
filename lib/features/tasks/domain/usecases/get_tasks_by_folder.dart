
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetTasksByFolder {
  final TaskRepository repository;

 const GetTasksByFolder(this.repository);

  Future<List<Task>> call(String folderId) async =>
      await repository.getTasksByFolder(folderId);
}
