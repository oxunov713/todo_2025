import 'package:get_it/get_it.dart';
import 'package:todo_2025/features/tasks/data/datasources/task_local_datasource.dart';
import 'package:todo_2025/features/tasks/domain/usecases/create_task.dart';
import 'package:todo_2025/features/tasks/domain/usecases/get_tasks_by_folder.dart';
import 'package:todo_2025/features/tasks/domain/usecases/update_task.dart';
import '../../features/folder/data/datasources/folder_local_datasource.dart';
import '../../features/folder/data/repositories/folder_repository_impl.dart';
import '../../features/folder/domain/repositories/folder_repository.dart';
import '../../features/folder/domain/usecases/create_folder.dart';
import '../../features/folder/domain/usecases/delete_folder.dart';
import '../../features/folder/domain/usecases/get_folders.dart';
import '../../features/folder/domain/usecases/update_folder.dart';
import '../../features/folder/presentation/cubit/folder_bloc.dart';
import '../../features/tasks/data/repositories/task_repository_impl.dart';
import '../../features/tasks/domain/repositories/task_repository.dart';
import '../../features/tasks/domain/usecases/delete_task.dart';
import '../../features/tasks/presentation/bloc/task_bloc.dart';
import '../services/isar_service.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  //  Isar init
  await IsarService().init();
  final isar = IsarService().isar;

  // Datasource
  getIt.registerLazySingleton(() => FolderLocalDatasource(isar));
  getIt.registerLazySingleton(() => TaskLocalDatasource(isar));

  // Repository
  getIt.registerLazySingleton<FolderRepository>(
    () => FolderRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(getIt()),
  );

  // UseCases
  getIt.registerLazySingleton(() => GetFolders(getIt()));
  getIt.registerLazySingleton(() => CreateFolder(getIt()));
  getIt.registerLazySingleton(() => UpdateFolder(getIt()));
  getIt.registerLazySingleton(() => DeleteFolder(getIt()));

  getIt.registerLazySingleton(() => GetTasksByFolder(getIt()));
  getIt.registerLazySingleton(() => CreateTask(getIt()));
  getIt.registerLazySingleton(() => UpdateTask(getIt()));
  getIt.registerLazySingleton(() => DeleteTask(getIt()));

  // Bloc
  getIt.registerFactory(
    () => FolderBloc(
      getFolders: getIt(),
      createFolder: getIt(),
      updateFolder: getIt(),
      deleteFolder: getIt(),
    ),
  );
  getIt.registerFactory(
    () => TaskBloc(
      getTasks: getIt(),
      createTask: getIt(),
      updateTask: getIt(),
      deleteTask: getIt(),
    ),
  );
}
