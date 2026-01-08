import 'package:isar/isar.dart';

import '../models/task_model.dart';

class TaskLocalDatasource {
  final Isar isar;

  const TaskLocalDatasource(this.isar);

  Future<List<TaskModel>> getTasksByFolder(String folderId) {
    return isar.taskModels.filter().folderIdEqualTo(folderId).findAll();
  }

  Future<void> createTask(TaskModel task) {
    return isar.writeTxn(() async {
      await isar.taskModels.put(task);
    });
  }

  Future<void> updateTask(TaskModel task) async {
    await isar.writeTxn(() async {
      // Avval o'chirib, keyin qo'shamiz
      final existingTask = await isar.taskModels
          .filter()
          .taskIdEqualTo(task.taskId)
          .findFirst();

      if (existingTask != null) {
        await isar.taskModels.delete(existingTask.id);
      }

      await isar.taskModels.put(task);
    });
  }

  Future<void> deleteTask(String taskId) async {
    final task = await isar.taskModels
        .filter()
        .taskIdEqualTo(taskId)
        .findFirst();

    if (task != null) {
      await isar.writeTxn(() async {
        final deleted = await isar.taskModels.delete(task.id);
        if (!deleted) {
          throw Exception("Task with id $taskId not deleted");
        }
      });
    } else {
      throw Exception("Task with id $taskId not found");
    }
  }
}
