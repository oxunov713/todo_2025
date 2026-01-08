part of "folder_bloc.dart";

abstract class FolderEvent {}

class FetchFolders extends FolderEvent {}

class AddFolder extends FolderEvent {
  final Folder folder;

  AddFolder(this.folder);
}

class DeleteFolderEvent extends FolderEvent {
  final String id;

  DeleteFolderEvent(this.id);
}

class UpdateFolderEvent extends FolderEvent {
  final Folder folder;

  UpdateFolderEvent(this.folder);
}
