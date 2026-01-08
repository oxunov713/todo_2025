import 'package:todo_2025/features/tasks/domain/repositories/task_repository.dart';

class DeleteTask {
  final TaskRepository repository;

 const DeleteTask(this.repository);

  Future<void> call(String id) async => await repository.deleteTask(id);
}
