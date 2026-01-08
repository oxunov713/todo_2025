import '../entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasksByFolder(String folderId);

  Future<void> createTask(Task task);

  Future<void> updateTask(Task task);

  Future<void> deleteTask(String id);
}
