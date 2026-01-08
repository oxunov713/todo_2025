import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/helper/color_helper.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../folder/domain/entities/folder.dart';
import '../../../folder/presentation/cubit/folder_bloc.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.toString();

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Workspace',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Organize your life',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Static Navigation Items
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _DrawerItem(
                    icon: Icons.dashboard_outlined,
                    selectedIcon: Icons.dashboard,
                    title: 'Dashboard',
                    route: '/',
                    isSelected: currentRoute == '/',
                    onTap: () {
                      context.pop();
                      context.go('/');
                    },
                  ),

                  _DrawerItem(
                    icon: Icons.check_box_outlined,
                    selectedIcon: Icons.check_box,
                    title: 'Tasks',
                    route: '/todo',
                    isSelected: currentRoute.startsWith('/todo'),
                    onTap: () {
                      context.pop();
                      context.go('/todo');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.note_outlined,
                    selectedIcon: Icons.note,
                    title: 'Notes',
                    route: '/notes',
                    isSelected: currentRoute.startsWith('/notes'),
                    onTap: () {
                      context.pop(context);
                      context.go('/notes');
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.calendar_today_outlined,
                    selectedIcon: Icons.calendar_today,
                    title: 'Calendar',
                    route: '/calendar',
                    isSelected: currentRoute.startsWith('/calendar'),
                    onTap: () {
                      context.pop();
                      context.go('/calendar');
                    },
                  ),
                ],
              ),
            ),
            Divider(height: 2),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Folders", style: Theme.of(context).textTheme.bodyLarge),
                  GestureDetector(
                    onTap: () => _showAddFolderBottomSheet(context),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primary,
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Folders Section (scrollable)
            Expanded(
              child: BlocBuilder<FolderBloc, FolderState>(
                builder: (context, state) {
                  if (state is FolderLoading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    );
                  }

                  if (state is FolderError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Error loading folders',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    );
                  }

                  // Optimized folder drawer section
                  if (state is FolderLoaded) {
                    if (state.folders.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            'No folders yet',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: state.folders.length,
                      itemBuilder: (context, index) {
                        final folder = state.folders[index];
                        final folderColor = getFolderColor(folder.colorName);
                        final isSelected = currentRoute == '/folders/${folder.id}';

                        return _DrawerItem(
                          icon: Icons.folder_outlined,
                          selectedIcon: Icons.folder,
                          iconColor: folderColor,
                          title: folder.name,
                          route: '/folders/${folder.id}',
                          isSelected: isSelected,
                          onTap: () {
                            context.pop(context);
                            // Navigate to tasks page with folder info
                            context.pushNamed(
                              'folder-tasks',
                              pathParameters: {'folderId': folder.id},
                              queryParameters: {
                                'name': folder.name,
                                'color': folder.colorName,
                              },
                            );
                          },
                        );
                      },
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddFolderBottomSheet(BuildContext context) {
    final nameController = TextEditingController();
    String selectedColorName = 'red';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'New Folder',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => context.pop(sheetContext),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Folder name input
                  TextField(
                    controller: nameController,
                    autofocus: true,
                    style: Theme.of(context).textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: 'Folder name',
                      prefixIcon: Icon(
                        Icons.folder_outlined,
                        size: 20,
                        color: getFolderColor(selectedColorName),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Color picker
                  Text('Color', style: Theme.of(context).textTheme.bodySmall),

                  const SizedBox(height: 12),

                  // Color options
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: AppColors.folderColors.map((color) {
                      final colorName = _getColorName(color);
                      final isSelected = selectedColorName == colorName;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedColorName = colorName;
                          });
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.15),
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(color: color, width: 2)
                                : null,
                          ),
                          child: Center(
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                              ),
                              child: isSelected
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 14,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // Create button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (nameController.text.trim().isNotEmpty) {
                          final folder = Folder(
                            id: Uuid().v4(),
                            name: nameController.text.trim(),
                            colorName: selectedColorName,
                            createdAt: DateTime.now(),
                          );
                          context.read<FolderBloc>().add(AddFolder(folder));
                          context.pop(sheetContext);
                        }
                      },
                      child: const Text('Create Folder'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getColorName(Color color) {
    if (color == Colors.red) return 'red';
    if (color == Colors.green) return 'green';
    if (color == Colors.blue) return 'blue';
    if (color == Colors.orange) return 'orange';
    if (color == Colors.purple) return 'purple';
    return 'red';
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final Color? iconColor;
  final String title;
  final String route;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget? trailing;

  const _DrawerItem({
    required this.icon,
    required this.selectedIcon,
    this.iconColor,
    required this.title,
    required this.route,
    required this.isSelected,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Material(
        color: isSelected
            ? theme.colorScheme.primary.withOpacity(0.08)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(
                  isSelected ? selectedIcon : icon,
                  size: 20,
                  color:
                      iconColor ??
                      (isSelected
                          ? theme.colorScheme.primary
                          : theme.textTheme.bodyMedium?.color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.textTheme.bodyLarge?.color,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
