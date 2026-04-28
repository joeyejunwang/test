import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

enum TaskFilter {
  all,
  pending,
  inProgress,
  completed,
}

class TaskProvider extends ChangeNotifier {
  List<TaskModel> _tasks = [];
  TaskFilter _currentFilter = TaskFilter.all;
  bool _isLoading = false;
  String? _error;
  SharedPreferences? _prefs;

  static const String _tasksKey = 'tasks';

  List<TaskModel> get tasks {
    switch (_currentFilter) {
      case TaskFilter.all:
        return List.unmodifiable(_tasks);
      case TaskFilter.pending:
        return List.unmodifiable(
          _tasks.where((t) => t.status == TaskStatus.pending).toList(),
        );
      case TaskFilter.inProgress:
        return List.unmodifiable(
          _tasks.where((t) => t.status == TaskStatus.inProgress).toList(),
        );
      case TaskFilter.completed:
        return List.unmodifiable(
          _tasks.where((t) => t.status == TaskStatus.completed).toList(),
        );
    }
  }

  List<TaskModel> get allTasks => List.unmodifiable(_tasks);
  TaskFilter get currentFilter => _currentFilter;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get totalTasks => _tasks.length;
  int get pendingTasks => _tasks.where((t) => t.status == TaskStatus.pending).length;
  int get inProgressTasks => _tasks.where((t) => t.status == TaskStatus.inProgress).length;
  int get completedTasks => _tasks.where((t) => t.status == TaskStatus.completed).length;

  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _prefs = await SharedPreferences.getInstance();
      final tasksJson = _prefs?.getString(_tasksKey);
      
      if (tasksJson != null) {
        final List<dynamic> decoded = jsonDecode(tasksJson);
        _tasks = decoded.map((json) => TaskModel.fromJson(json)).toList();
        _tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      }
    } catch (e) {
      _error = 'Failed to load tasks: $e';
      debugPrint('Error loading tasks: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveTasks() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
      final tasksJson = jsonEncode(_tasks.map((t) => t.toJson()).toList());
      await _prefs?.setString(_tasksKey, tasksJson);
    } catch (e) {
      _error = 'Failed to save tasks: $e';
      debugPrint('Error saving tasks: $e');
      notifyListeners();
    }
  }

  Future<void> addTask(TaskModel task) async {
    _tasks.insert(0, task);
    notifyListeners();
    await _saveTasks();
  }

  Future<void> updateTask(TaskModel updatedTask) async {
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
      await _saveTasks();
    }
  }

  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
    await _saveTasks();
  }

  Future<void> toggleTaskStatus(String taskId) async {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      final task = _tasks[index];
      TaskStatus newStatus;
      
      switch (task.status) {
        case TaskStatus.pending:
          newStatus = TaskStatus.inProgress;
          break;
        case TaskStatus.inProgress:
          newStatus = TaskStatus.completed;
          break;
        case TaskStatus.completed:
          newStatus = TaskStatus.pending;
          break;
      }

      _tasks[index] = task.copyWith(status: newStatus);
      notifyListeners();
      await _saveTasks();
    }
  }

  void setFilter(TaskFilter filter) {
    if (_currentFilter != filter) {
      _currentFilter = filter;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
