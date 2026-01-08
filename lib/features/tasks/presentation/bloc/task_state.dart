import '../../domain/entities/task.dart';
import 'package:equatable/equatable.dart';

enum TaskStatusState { initial, loading, loaded, error }

class TaskState extends Equatable {
  final TaskStatusState status;
  final List<Task> tasks;
  final String? error;

  const TaskState({
    required this.status,
    required this.tasks,
    this.error,
  });


  factory TaskState.initial() => const TaskState(
    status: TaskStatusState.initial,
    tasks: [],
    error: null,
  );


  TaskState copyWith({
    TaskStatusState? status,
    List<Task>? tasks,
    String? error,
  }) {
    return TaskState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, tasks, error];
}
