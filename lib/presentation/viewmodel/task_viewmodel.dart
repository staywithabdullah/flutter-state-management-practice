import 'package:flutter/material.dart';
import 'package:taskmanager/presentation/models/task_model.dart';

class TaskViewmodel extends ChangeNotifier {
  List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  void add(TaskModel task) {
    _tasks.add(task);
    notifyListeners();
  }

  void markAsComplete(String taskId) {
    // _tasks.where((task)=> task.id==taskId)
    for (TaskModel task in tasks) {
      if (task.id == taskId) {
        task.isComplete = true;
        notifyListeners();
        return;
      }
    }
  }
}
