import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../services/task_storage_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskStorageService _storageService = TaskStorageService();
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Task> get completedTasks => _tasks.where((task) => task.isComplete).toList();
  List<Task> get incompleteTasks => _tasks.where((task) => !task.isComplete).toList();

  TaskProvider() {
    loadTasks();
  }

  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _storageService.loadTasks();
      _tasks.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      _error = null;
    } catch (e) {
      _error = 'Failed to load tasks: $e';
      _tasks = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTask(String title, String description) async {
    if (title.trim().isEmpty) {
      _error = 'Title cannot be empty';
      notifyListeners();
      return;
    }

    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
      isComplete: false,
      timestamp: DateTime.now(),
    );

    _tasks.insert(0, task);
    notifyListeners();

    final success = await _storageService.saveTasks(_tasks);
    if (!success) {
      _error = 'Failed to save task';
      notifyListeners();
    }
  }

  Future<void> toggleTaskComplete(String taskId) async {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) return;

    _tasks[index] = _tasks[index].copyWith(isComplete: !_tasks[index].isComplete);
    notifyListeners();

    final success = await _storageService.saveTasks(_tasks);
    if (!success) {
      _error = 'Failed to update task';
      notifyListeners();
    }
  }

  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();

    final success = await _storageService.saveTasks(_tasks);
    if (!success) {
      _error = 'Failed to delete task';
      notifyListeners();
    }
  }

  Future<void> updateTask(Task updatedTask) async {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index == -1) return;

    _tasks[index] = updatedTask;
    notifyListeners();

    final success = await _storageService.saveTasks(_tasks);
    if (!success) {
      _error = 'Failed to update task';
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
