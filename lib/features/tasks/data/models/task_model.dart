import 'package:isar/isar.dart';

import '../../domain/entities/task.dart';

part 'task_model.g.dart';

@Collection()
class TaskModel {
  Id id = Isar.autoIncrement;

  /// Domain id
  late String taskId;

  /// Folder bilan bog‘lanish
  late String folderId;

  late String title;
  String? description;

  @Enumerated(EnumType.name)
  late TaskStatus status;

  DateTime? dueDate;
  late DateTime createdAt;

  TaskModel();

  // Entity → Model
  TaskModel.fromEntity(Task task) {
    taskId = task.id;
    folderId = task.folderId;
    title = task.title;
    description = task.description;
    status = task.status;
    dueDate = task.dueDate;
    createdAt = task.createdAt;
  }

  // Model → Entity
  Task toEntity() {
    return Task(
      id: taskId,
      folderId: folderId,
      title: title,
      description: description,
      status: status,
      dueDate: dueDate,
      createdAt: createdAt,
    );
  }
}
