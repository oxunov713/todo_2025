import 'package:bloc/bloc.dart';
import '../../domain/entities/folder.dart';
import '../../domain/usecases/create_folder.dart';
import '../../domain/usecases/delete_folder.dart';
import '../../domain/usecases/get_folders.dart';
import '../../domain/usecases/update_folder.dart';
part 'folder_event.dart';
part 'folder_state.dart';

class FolderBloc extends Bloc<FolderEvent, FolderState> {
  final GetFolders getFolders;
  final CreateFolder createFolder;
  final UpdateFolder updateFolder;
  final DeleteFolder deleteFolder;

  FolderBloc({
    required this.getFolders,
    required this.createFolder,
    required this.updateFolder,
    required this.deleteFolder,
  }) : super(FolderInitial()) {
    on<FetchFolders>(_onFetchFolders);
    on<AddFolder>(_onAddFolder);
    on<DeleteFolderEvent>(_onDeleteFolder);
    on<UpdateFolderEvent>(_onUpdateFolder);
  }

  Future<void> _onFetchFolders(
      FetchFolders event,
      Emitter<FolderState> emit,
      ) async {
    emit(FolderLoading());
    try {
      final folders = await getFolders();
      emit(FolderLoaded(folders));
    } catch (e) {
      emit(FolderError(e.toString()));
    }
  }

  Future<void> _onAddFolder(
      AddFolder event,
      Emitter<FolderState> emit,
      ) async {
    try {
      await createFolder(event.folder);
      add(FetchFolders());
    } catch (e) {
      emit(FolderError(e.toString()));
    }
  }

  Future<void> _onDeleteFolder(
      DeleteFolderEvent event,
      Emitter<FolderState> emit,
      ) async {
    try {
      await deleteFolder(event.id);
      add(FetchFolders());
    } catch (e) {
      emit(FolderError(e.toString()));
    }
  }

  Future<void> _onUpdateFolder(
      UpdateFolderEvent event,
      Emitter<FolderState> emit,
      ) async {
    try {
      await updateFolder(event.folder);
      add(FetchFolders());
    } catch (e) {
      emit(FolderError(e.toString()));
    }
  }
}
