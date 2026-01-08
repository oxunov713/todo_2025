

import '../entities/folder.dart';

abstract class FolderRepository {
  Future<List<Folder>> getFolders();

  Future<void> createFolder(Folder folder);

  Future<void> updateFolder(Folder folder);

  Future<void> deleteFolder(String id);
}
