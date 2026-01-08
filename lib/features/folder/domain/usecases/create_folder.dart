import '../entities/folder.dart';
import '../repositories/folder_repository.dart';

class CreateFolder {
  final FolderRepository repository;

 const CreateFolder(this.repository);

  Future<void> call(Folder folder) async => await repository.createFolder(folder);
}
