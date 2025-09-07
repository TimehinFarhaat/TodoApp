import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/api_service.dart';

class TaskProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  List<Task> _tasks = [];
  bool _loading = false;

  List<Task> get tasks => _tasks;
  bool get isLoading => _loading;

  Future<void> loadTasks() async {
    _loading = true;
    notifyListeners();
    _tasks = await _api.fetchTasks();
    _loading = false;
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    final newTask = await _api.createTask(task);
    _tasks.add(newTask);
    notifyListeners();
  }

  Future<void> updateTask(String id, Task task) async {
    final updated = await _api.updateTask(id, task);
    int index = _tasks.indexWhere((t) => t.id == id);
    _tasks[index] = updated;
    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    await _api.deleteTask(id);
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
