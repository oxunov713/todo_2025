import 'package:todo_2025/features/tasks/domain/entities/task.dart';

import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_datasource.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl extends TaskRepository {
  final TaskLocalDatasource localDatasource;

  TaskRepositoryImpl(this.localDatasource);

  @override
  Future<void> createTask(Task task) async {
    final model = TaskModel.fromEntity(task);
    await localDatasource.createTask(model);
  }

  @override
  Future<void> deleteTask(String id) async {
    await localDatasource.deleteTask(id);
  }

  @override
  Future<List<Task>> getTasksByFolder(String folderId) async {
    final models = await localDatasource.getTasksByFolder(folderId);
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> updateTask(Task task) async {
    final model = TaskModel.fromEntity(task);
    await localDatasource.updateTask(model);
  }
}
