import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskmanager/presentation/models/task_model.dart';
import 'package:taskmanager/presentation/viewmodel/task_viewmodel.dart';

class TaskAddPage extends StatefulWidget {
  const TaskAddPage({super.key});

  @override
  State<TaskAddPage> createState() => _TaskAddPageState();
}

class _TaskAddPageState extends State<TaskAddPage> {
  final TextEditingController _taskController = .new();
  @override
  void dispose() {
    super.dispose();
    _taskController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Task')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            spacing: 10,
            children: [
              TextField(
                controller: _taskController,
                decoration: InputDecoration(
                  hintText: 'Enter task',
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final taskText = _taskController.text.trim();
                    final task = TaskModel(
                      id: DateTime.now().toIso8601String(),
                      task: taskText,
                      createdAt: DateTime.now(),
                    );

                    context.read<TaskViewmodel>().add(task);
                    _taskController.clear();
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: Text('Add Task'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
