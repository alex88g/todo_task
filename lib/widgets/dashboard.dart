// lib/widgets/dashboard.dart

import 'package:flutter/material.dart';
import '../data/todo_model.dart';
import 'glass.dart';

class DashboardHeader extends StatelessWidget {
  final List<ToDo> tasks;

  const DashboardHeader({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final total = tasks.length;
    final completed = tasks.where((t) => t.completed).length;
    final pending = total - completed;

    return Glass(
      blur: 18,
      opacity: 0.15,
      radius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            _statBox("Total", total.toString(), Colors.blue),
            const SizedBox(width: 20),
            _statBox("Done", completed.toString(), Colors.green),
            const SizedBox(width: 20),
            _statBox("Pending", pending.toString(), Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String title, String value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 14, color: Colors.black54)),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color),
          ),
        ],
      ),
    );
  }
}
