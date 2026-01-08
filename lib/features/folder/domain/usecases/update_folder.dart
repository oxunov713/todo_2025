import '../entities/folder.dart';
import '../repositories/folder_repository.dart';

class UpdateFolder {
  final FolderRepository repository;

 const UpdateFolder(this.repository);

  Future<void> call(Folder folder) async =>
      await repository.updateFolder(folder);
}
