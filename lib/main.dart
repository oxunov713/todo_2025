import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_2025/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:todo_2025/features/tasks/presentation/bloc/task_event.dart';

import 'core/di/injection_container.dart';
import 'core/router/app_router.dart';
import 'core/styles/app_theme.dart';
import 'features/folder/presentation/cubit/folder_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await init(); // DI + Isar init

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<FolderBloc>(
          create: (context) => getIt<FolderBloc>()..add(FetchFolders()),
        ),
        BlocProvider<TaskBloc>(create: (context) => getIt<TaskBloc>()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _router = AppRouter.router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Todo App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}
