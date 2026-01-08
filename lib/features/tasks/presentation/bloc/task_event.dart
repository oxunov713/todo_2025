import '../../domain/entities/task.dart';

abstract class TaskEvent {}

class LoadTasks extends TaskEvent {
  final String folderId;

  LoadTasks(this.folderId);
}

class AddTask extends TaskEvent {
  final Task task;

  AddTask(this.task);
}

class UpdateTaskEvent extends TaskEvent {
  final Task task;

  UpdateTaskEvent(this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final String taskId;

  DeleteTaskEvent(this.taskId);
}

class MoveTask extends TaskEvent {
  final String taskId;

  final TaskStatus newStatus;

  MoveTask(this.taskId, this.newStatus);
}

class ReorderTasks extends TaskEvent {
  final String folderId;
  final List<Task> reorderedTasks;

  ReorderTasks(this.folderId, this.reorderedTasks);
}
