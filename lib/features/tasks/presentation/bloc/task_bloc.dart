import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_2025/features/tasks/presentation/bloc/task_event.dart';
import 'package:todo_2025/features/tasks/presentation/bloc/task_state.dart';

import '../../domain/entities/task.dart';
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks_by_folder.dart';
import '../../domain/usecases/update_task.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasksByFolder getTasks;
  final CreateTask createTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;

  TaskBloc({
    required this.getTasks,
    required this.createTask,
    required this.updateTask,
    required this.deleteTask,
  }) : super(TaskState.initial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<MoveTask>(_onMoveTask);
    on<DeleteTaskEvent>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(state.copyWith(status: TaskStatusState.loading));
    try {
      final tasks = await getTasks(event.folderId);

      // ✅ YECHIM: Yangi state yaratamiz, copyWith emas!
      emit(TaskState(
        tasks: tasks,
        status: TaskStatusState.loaded,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(status: TaskStatusState.error, error: e.toString()));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
    try {
      // UI ga darhol qo'shish
      final updatedTasks = List<Task>.from(state.tasks)..add(event.task);
      emit(state.copyWith(tasks: updatedTasks));

      // DB ga qo'shish
      await createTask(event.task);
    } catch (e) {
      // rollback
      final rollbackTasks = List<Task>.from(state.tasks);
      rollbackTasks.removeWhere((t) => t.id == event.task.id);
      emit(
        state.copyWith(
          tasks: rollbackTasks,
          status: TaskStatusState.error,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> _onMoveTask(MoveTask event, Emitter<TaskState> emit) async {
    final oldTasks = List<Task>.from(state.tasks);
    final taskIndex = state.tasks.indexWhere((t) => t.id == event.taskId);

    if (taskIndex == -1) return;

    final task = state.tasks[taskIndex];
    if (task.status == event.newStatus) return;

    final updatedTask = task.copyWith(status: event.newStatus);
    final updatedTasks = List<Task>.from(state.tasks);
    updatedTasks[taskIndex] = updatedTask;

    emit(state.copyWith(tasks: updatedTasks));

    try {
      await updateTask(updatedTask);

      // ✅ YECHIM: DB'dan qayta yuklaymiz
      final freshTasks = await getTasks(task.folderId);
      emit(TaskState(
        tasks: freshTasks,
        status: TaskStatusState.loaded,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        tasks: oldTasks,
        status: TaskStatusState.error,
        error: "Taskni ko'chirishda xatolik: $e",
      ));
    }
  }

  Future<void> _onUpdateTask(
      UpdateTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    emit(state.copyWith(status: TaskStatusState.loading));
    try {
      await updateTask(event.task);
      final tasks = await getTasks(event.task.folderId);

      // ✅ YECHIM: Yangi state yaratamiz
      emit(TaskState(
        tasks: tasks,
        status: TaskStatusState.loaded,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(status: TaskStatusState.error, error: e.toString()));
    }
  }

  Future<void> _onDeleteTask(
      DeleteTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    // Avvalgi holatni saqlaymiz
    final oldTasks = List<Task>.from(state.tasks);

    try {
      // Optimistic update: state.tasks dan o'chirish
      final taskIndex = state.tasks.indexWhere((t) => t.id == event.taskId);
      if (taskIndex == -1) return;

      final updatedTasks = List<Task>.from(state.tasks)..removeAt(taskIndex);
      emit(state.copyWith(tasks: updatedTasks));

      // DB'dan o'chirish
      await deleteTask(event.taskId);
    } catch (e) {
      // Rollback
      emit(
        state.copyWith(
          tasks: oldTasks,
          status: TaskStatusState.error,
          error: e.toString(),
        ),
      );
    }
  }
}