// lib/services/sort_service.dart

import '../data/todo_model.dart';

class SortService {
  static List<ToDo> sortTasks(List<ToDo> tasks) {
    final priorityRank = {
      "High": 3,
      "Medium": 2,
      "Low": 1,
    };

    tasks.sort((a, b) {
      /// 1. Date first
      if (a.date != null && b.date != null) {
        final dateCompare = a.date!.compareTo(b.date!);
        if (dateCompare != 0) return dateCompare;
      }

      /// 2. Priority next
      final pA = priorityRank[a.priority]!;
      final pB = priorityRank[b.priority]!;
      if (pA != pB) return pB - pA; // high first

      /// 3. Completed last (unchecked first)
      if (a.completed != b.completed) {
        return a.completed ? 1 : -1;
      }

      return a.task.compareTo(b.task);
    });

    return tasks;
  }
}
