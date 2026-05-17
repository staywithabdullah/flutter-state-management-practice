class TaskModel {
  final String id;
  final String task;
  final DateTime createdAt;
  bool isComplete;

  TaskModel({
    required this.id,
    required this.task,
    required this.createdAt,
    this.isComplete = false,
  });
}
