part of 'folder_bloc.dart';

abstract class FolderState {}

class FolderInitial extends FolderState {}

class FolderLoading extends FolderState {}

class FolderLoaded extends FolderState {
  final List<Folder> folders;
  FolderLoaded(this.folders);
}

class FolderError extends FolderState {
  final String message;
  FolderError(this.message);
}
