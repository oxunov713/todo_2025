import '../entities/task.dart';
import '../repositories/task_repository.dart';

class UpdateTask {
  final TaskRepository repository;

  const UpdateTask(this.repository);

  Future<void> call(Task task) async => await repository.updateTask(task);
}
