import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/folder/presentation/pages/folder_page.dart';
import '../../features/tasks/presentation/pages/task_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'dashboard',
        builder: (context, state) => DashboardPage(),
      ),
      GoRoute(
        path: '/folders',
        name: 'folders',
        builder: (context, state) => const FolderPage(),
        routes: [
          GoRoute(
            path: ':folderId',
            name: 'folder-tasks',
            builder: (context, state) {
              final folderId = state.pathParameters['folderId']!;
              final folderName = state.uri.queryParameters['name'] ?? 'Tasks';
              final folderColor = state.uri.queryParameters['color'];
              return TaskPage(
                folderId: folderId,
                folderName: folderName,
                folderColor: folderColor,
              );
            },
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error: ${state.error}'))),
  );
}
