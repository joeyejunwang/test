import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class FilterChipsWidget extends StatelessWidget {
  const FilterChipsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              _buildFilterChip(
                context: context,
                label: 'All',
                count: taskProvider.totalTasks,
                isSelected: taskProvider.currentFilter == TaskFilter.all,
                onSelected: () => taskProvider.setFilter(TaskFilter.all),
              ),
              const SizedBox(width: 8),
              _buildFilterChip(
                context: context,
                label: 'Pending',
                count: taskProvider.pendingTasks,
                isSelected: taskProvider.currentFilter == TaskFilter.pending,
                onSelected: () => taskProvider.setFilter(TaskFilter.pending),
              ),
              const SizedBox(width: 8),
              _buildFilterChip(
                context: context,
                label: 'In Progress',
                count: taskProvider.inProgressTasks,
                isSelected: taskProvider.currentFilter == TaskFilter.inProgress,
                onSelected: () => taskProvider.setFilter(TaskFilter.inProgress),
              ),
              const SizedBox(width: 8),
              _buildFilterChip(
                context: context,
                label: 'Completed',
                count: taskProvider.completedTasks,
                isSelected: taskProvider.currentFilter == TaskFilter.completed,
                onSelected: () => taskProvider.setFilter(TaskFilter.completed),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip({
    required BuildContext context,
    required String label,
    required int count,
    required bool isSelected,
    required VoidCallback onSelected,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? colorScheme.onSecondaryContainer
                    : colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? colorScheme.secondaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        selected: isSelected,
        onSelected: (_) => onSelected(),
        showCheckmark: false,
        selectedColor: colorScheme.secondaryContainer,
        backgroundColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      ),
    );
  }
}
