import 'package:flutter/material.dart';
import '../providers/task_provider.dart';

class EmptyStateWidget extends StatelessWidget {
  final TaskFilter filter;

  const EmptyStateWidget({
    super.key,
    required this.filter,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getIcon(),
                  size: 64,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                _getTitle(),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _getMessage(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/task-form');
                },
                icon: const Icon(Icons.add),
                label: const Text('Create Your First Task'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIcon() {
    switch (filter) {
      case TaskFilter.all:
        return Icons.task_alt;
      case TaskFilter.pending:
        return Icons.schedule;
      case TaskFilter.inProgress:
        return Icons.play_circle_outline;
      case TaskFilter.completed:
        return Icons.check_circle_outline;
    }
  }

  String _getTitle() {
    switch (filter) {
      case TaskFilter.all:
        return 'No Tasks Yet';
      case TaskFilter.pending:
        return 'No Pending Tasks';
      case TaskFilter.inProgress:
        return 'No Tasks In Progress';
      case TaskFilter.completed:
        return 'No Completed Tasks';
    }
  }

  String _getMessage() {
    switch (filter) {
      case TaskFilter.all:
        return 'Start by creating your first task.\nTap the button below to get started!';
      case TaskFilter.pending:
        return 'Great job! You have no pending tasks.\nAll caught up!';
      case TaskFilter.inProgress:
        return 'You\'re not working on any tasks right now.\nStart something new!';
      case TaskFilter.completed:
        return 'Complete some tasks to see them here.\nKeep going!';
    }
  }
}
