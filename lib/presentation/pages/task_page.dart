import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskmanager/presentation/pages/task_add_page.dart';
import 'package:taskmanager/presentation/viewmodel/task_viewmodel.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager')),
      body: SafeArea(
        child: Consumer<TaskViewmodel>(
          builder: (context, taskviewmodel, child) {
            final tasks = taskviewmodel.tasks;
            
            // decending sort
            tasks.sort((a, b) {
              return b.createdAt.compareTo(a.createdAt);
            });

            return tasks.isEmpty
                ? Center(child: Text('No tasks found'))
                : ListView.builder(
                    itemCount: tasks.length,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    itemBuilder: (context, index) {
                      final currentTask = tasks[index];
                      return Container(
                        margin: EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          tileColor: Colors.blue,
                          title: Text(
                            currentTask.task,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              decorationColor: Colors.black,
                              decoration: currentTask.isComplete
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),

                          trailing: IconButton(
                            onPressed: () {
                              context.read<TaskViewmodel>().markAsComplete(currentTask.id);
                            },
                            icon: Icon(Icons.done, color: Colors.white),
                          ),
                        ),
                      );
                    },
                  );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TaskAddPage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
