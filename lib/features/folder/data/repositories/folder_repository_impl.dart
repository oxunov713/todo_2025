
import '../../domain/entities/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../datasources/folder_local_datasource.dart';
import '../models/folder_model.dart';

class FolderRepositoryImpl implements FolderRepository {
  final FolderLocalDatasource localDatasource;

  FolderRepositoryImpl(this.localDatasource);

  @override
  Future<List<Folder>> getFolders() async {
    final models = await localDatasource.getFolders();
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> createFolder(Folder folder) async {
    final model = FolderModel.fromEntity(folder);
    await localDatasource.saveFolder(model);
  }

  @override
  Future<void> updateFolder(Folder folder) async {
    final model = FolderModel.fromEntity(folder);
    await localDatasource.updateFolder(model);
  }

  @override
  Future<void> deleteFolder(String id) async {
    await localDatasource.deleteFolder(id);
  }
}
