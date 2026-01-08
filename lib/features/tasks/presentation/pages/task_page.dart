import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_2025/features/tasks/domain/entities/task.dart';
import 'package:todo_2025/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:todo_2025/features/tasks/presentation/bloc/task_event.dart';
import 'package:todo_2025/features/tasks/presentation/bloc/task_state.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/styles/app_colors.dart';

class TaskPage extends StatefulWidget {
  final String folderId;
  final String folderName;
  final String? folderColor;

  const TaskPage({
    Key? key,
    required this.folderId,
    required this.folderName,
    this.folderColor,
  }) : super(key: key);

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  @override
  void initState() {
    super.initState();
    context.read<TaskBloc>().add(LoadTasks(widget.folderId));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = _getFolderAccentColor();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.pop(),
        ),
        title: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: accentColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                widget.folderName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add_rounded, color: accentColor, size: 24),
            onPressed: () => _showAddTaskDialog(context),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state.status == TaskStatusState.loading) {
            return Center(child: CircularProgressIndicator(color: accentColor));
          }

          if (state.status == TaskStatusState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, color: AppColors.error, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    state.error ?? 'Unknown error',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          final todoTasks = state.tasks
              .where((task) => task.status == TaskStatus.todo)
              .toList();
          final doingTasks = state.tasks
              .where((task) => task.status == TaskStatus.doing)
              .toList();
          final doneTasks = state.tasks
              .where((task) => task.status == TaskStatus.done)
              .toList();

          return LayoutBuilder(
            builder: (context, constraints) {
              // Responsive: mobile vs tablet/desktop
              final isMobile = constraints.maxWidth < 600;

              if (isMobile) {
                // Mobile: Horizontal scroll
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _KanbanColumn(
                        title: 'To Do',
                        color: AppColors.priorityLow,
                        tasks: todoTasks,
                        status: TaskStatus.todo,
                        folderId: widget.folderId,
                        width: constraints.maxWidth * 0.85,
                      ),
                      const SizedBox(width: 12),
                      _KanbanColumn(
                        title: 'In Progress',
                        color: AppColors.priorityMedium,
                        tasks: doingTasks,
                        status: TaskStatus.doing,
                        folderId: widget.folderId,
                        width: constraints.maxWidth * 0.85,
                      ),
                      const SizedBox(width: 12),
                      _KanbanColumn(
                        title: 'Done',
                        color: AppColors.priorityHigh,
                        tasks: doneTasks,
                        status: TaskStatus.done,
                        folderId: widget.folderId,
                        width: constraints.maxWidth * 0.85,
                      ),
                    ],
                  ),
                );
              } else {
                // Tablet/Desktop: Grid layout
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _KanbanColumn(
                          title: 'To Do',
                          color: AppColors.priorityLow,
                          tasks: todoTasks,
                          status: TaskStatus.todo,
                          folderId: widget.folderId,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _KanbanColumn(
                          title: 'In Progress',
                          color: AppColors.priorityMedium,
                          tasks: doingTasks,
                          status: TaskStatus.doing,
                          folderId: widget.folderId,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _KanbanColumn(
                          title: 'Done',
                          color: AppColors.priorityHigh,
                          tasks: doneTasks,
                          status: TaskStatus.done,
                          folderId: widget.folderId,
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  Color _getFolderAccentColor() {
    final colorMap = {
      'red': Colors.red,
      'green': Colors.green,
      'blue': Colors.blue,
      'orange': Colors.orange,
      'purple': Colors.purple,
    };
    return colorMap[widget.folderColor?.toLowerCase()] ?? AppColors.accent;
  }

  void _showAddTaskDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    TaskStatus selectedStatus = TaskStatus.todo;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(
            'Add New Task',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'Enter task title',
                  ),
                  autofocus: true,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    hintText: 'Enter task description (optional)',
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<TaskStatus>(
                  value: selectedStatus,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: const [
                    DropdownMenuItem(
                      value: TaskStatus.todo,
                      child: Text('To Do'),
                    ),
                    DropdownMenuItem(
                      value: TaskStatus.doing,
                      child: Text('In Progress'),
                    ),
                    DropdownMenuItem(
                      value: TaskStatus.done,
                      child: Text('Done'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedStatus = value!;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isNotEmpty) {
                  final newTask = Task(
                    id: Uuid().v4(),
                    folderId: widget.folderId,
                    title: titleController.text.trim(),
                    description: descriptionController.text.trim().isEmpty
                        ? null
                        : descriptionController.text.trim(),
                    status: selectedStatus,
                    createdAt: DateTime.now(),
                  );
                  context.read<TaskBloc>().add(AddTask(newTask));
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}

class _KanbanColumn extends StatelessWidget {
  final String title;
  final Color color;
  final List<Task> tasks;
  final TaskStatus status;
  final String folderId;
  final double? width;

  const _KanbanColumn({
    required this.title,
    required this.color,
    required this.tasks,
    required this.status,
    required this.folderId,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.border,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark ? AppColors.borderDark : AppColors.border,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${tasks.length}',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Tasks List with DragTarget
          Flexible(
            child: DragTarget<Map<String, Object?>>(
              onWillAcceptWithDetails: (details) {
                final data = details.data;
                final draggedTask = data['task'] as Task;
                // Accept only if status is different
                return draggedTask.status != status;
              },
              onAcceptWithDetails: (details) {
                final data = details.data;
                final draggedTask = data['task'] as Task;

                // Update task status
                final updatedTask = draggedTask.copyWith(status: status);
                context.read<TaskBloc>().add(MoveTask(updatedTask.id, status));
              },
              builder: (context, candidateData, rejectedData) {
                final isAccepting = candidateData.isNotEmpty;

                return Container(
                  decoration: BoxDecoration(
                    color: isAccepting
                        ? color.withOpacity(0.05)
                        : Colors.transparent,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(8),
                    ),
                  ),
                  child: tasks.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'No tasks',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.all(8),
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return _TaskCard(
                              key: ValueKey(task.id),
                              task: task,
                              color: color,
                              folderId: folderId,
                            );
                          },
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final Task task;
  final Color color;
  final String folderId;

  const _TaskCard({
    Key? key,
    required this.task,
    required this.color,
    required this.folderId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ✅ Mobile tekshiruvi
    final isMobile = MediaQuery.of(context).size.width < 600;

    // Mobile'da drag-drop o'chirilgan
    if (isMobile) {
      return _buildCard(context, isDark);
    }

    // Desktop'da drag-drop yoniq
    return LongPressDraggable<Map<String, dynamic>>(
      data: {'task': task, 'folderId': folderId},
      feedback: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(8),
        child: Opacity(
          opacity: 0.8,
          child: Container(
            width: 280,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color, width: 2),
            ),
            child: _buildCardContent(context, isDark, true),
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _buildCard(context, isDark),
      ),
      child: _buildCard(context, isDark),
    );
  }

  Widget _buildCard(BuildContext context, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.border,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => _showTaskDetails(context),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: _buildCardContent(context, isDark, false),
          ),
        ),
      ),
    );
  }

  Widget _buildCardContent(BuildContext context, bool isDark, bool isDragging) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                task.title,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!isDragging) ...[
              // ✅ Mobile'da quick status change
              if (isMobile)
                PopupMenuButton<TaskStatus>(
                  icon: Icon(
                    Icons.more_vert,
                    size: 18,
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: TaskStatus.todo,
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.priorityLow,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text('To Do'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: TaskStatus.doing,
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.priorityMedium,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text('In Progress'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: TaskStatus.done,
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.green, // ✅ Yashil
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text('Done'),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem(
                      value: null,
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline,
                              size: 16,
                              color: AppColors.error),
                          const SizedBox(width: 8),
                          Text('Delete',
                              style: TextStyle(color: AppColors.error)),
                        ],
                      ),
                    ),
                  ],
                  onSelected: (status) {
                    if (status == null) {
                      // Delete
                      context.read<TaskBloc>().add(DeleteTaskEvent(task.id));
                    } else if (status != task.status) {
                      // Move
                      context.read<TaskBloc>().add(MoveTask(task.id, status));
                    }
                  },
                ),

              // Desktop'da faqat delete
              if (!isMobile)
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 18),
                  color: AppColors.error,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    context.read<TaskBloc>().add(DeleteTaskEvent(task.id));
                  },
                ),
            ],
          ],
        ),
        if (task.description != null && task.description!.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            task.description!,
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        if (task.dueDate != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 12, color: color),
              const SizedBox(width: 4),
              Text(
                '${task.dueDate!.day}/${task.dueDate!.month}/${task.dueDate!.year}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }



  void _showTaskDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    task.title,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ],
            ),
            if (task.description != null && task.description!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                task.description!,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Text(
                'Status: ${_getStatusText(task.status)}',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: color),
              ),
            ),
            if (task.dueDate != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined, size: 16, color: color),
                  const SizedBox(width: 8),
                  Text(
                    'Due: ${task.dueDate!.day}/${task.dueDate!.month}/${task.dueDate!.year}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'To Do';
      case TaskStatus.doing:
        return 'In Progress';
      case TaskStatus.done:
        return 'Done';
    }
  }
}
