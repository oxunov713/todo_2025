import 'package:isar/isar.dart';

import '../../domain/entities/folder.dart';

part 'folder_model.g.dart';

@Collection()
class FolderModel {
  Id id = Isar.autoIncrement;

  late String folderId;
  late String name;
  late String colorName;
  late DateTime createdAt;
  DateTime? updatedAt;

  FolderModel();

  // Entity → Model
  FolderModel.fromEntity(Folder folder) {
    folderId = folder.id;
    name = folder.name;
    colorName = folder.colorName;
    createdAt = folder.createdAt;
    updatedAt = folder.updatedAt;
  }

  // Model → Entity
  Folder toEntity() {
    return Folder(
      id: folderId,
      name: name,
      colorName: colorName,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
