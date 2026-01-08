import '../entities/folder.dart';
import '../repositories/folder_repository.dart';

class GetFolders {
  final FolderRepository repository;

 const GetFolders(this.repository);

  Future<List<Folder>> call() async => await repository.getFolders();
}
