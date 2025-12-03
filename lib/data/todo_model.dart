// lib/data/todo_model.dart

class ToDo {
  final int? id;
  final String task;
  final bool completed;
  final String? imagePath;
  final String category;
  final String priority;
  final DateTime? date;

  const ToDo({
    this.id,
    required this.task,
    required this.completed,
    this.imagePath,
    required this.category,
    required this.priority,
    this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "task": task,
      "completed": completed ? 1 : 0,
      "imagePath": imagePath,
      "category": category,
      "priority": priority,
      "date": date?.toIso8601String(),
    };
  }

  factory ToDo.fromMap(Map<String, dynamic> map) {
    return ToDo(
      id: map["id"],
      task: map["task"],
      completed: map["completed"] == 1,
      imagePath: map["imagePath"],
      category: map["category"],
      priority: map["priority"],
      date: map["date"] != null ? DateTime.parse(map["date"]) : null,
    );
  }
}
