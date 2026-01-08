import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:todo_2025/features/tasks/data/models/task_model.dart';
import '../../features/folder/data/models/folder_model.dart';

class IsarService {
  late final Isar isar;

  // Singleton
  static final IsarService _instance = IsarService._internal();

  factory IsarService() => _instance;

  IsarService._internal();

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();

    isar = await Isar.open(
      [FolderModelSchema, TaskModelSchema],
      directory: dir.path,
      name: 'todo_task_db',
    );
  }
}
