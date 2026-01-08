
import '../repositories/folder_repository.dart';

class DeleteFolder {
  final FolderRepository repository;

 const DeleteFolder(this.repository);

  Future<void> call(String id) async => await repository.deleteFolder(id);
}
