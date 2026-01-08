import 'package:isar/isar.dart';

import '../models/folder_model.dart';

class FolderLocalDatasource {
  final Isar isar;

  FolderLocalDatasource(this.isar);

  Future<List<FolderModel>> getFolders() async {
    return await isar.folderModels.where().findAll();
  }

  Future<void> saveFolder(FolderModel folder) {
    return isar.writeTxn(() async {
      await isar.folderModels.put(folder);
    });
  }

  Future<void> updateFolder(FolderModel folder) {
    return isar.writeTxn(() async {
      await isar.folderModels.put(folder);
    });
  }

  Future<void> deleteFolder(String folderId) async {
    final folder = await isar.folderModels
        .filter()
        .folderIdEqualTo(folderId)
        .findFirst();

    if (folder != null) {
      await isar.writeTxn(() async {
        await isar.folderModels.delete(folder.id);
      });
    }
  }
}
