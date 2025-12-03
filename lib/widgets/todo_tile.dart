// lib/widgets/todo_tile.dart

import 'dart:io';
import 'package:flutter/material.dart';
import '../data/todo_model.dart';
import '../utils/categories.dart';
import '../widgets/glass.dart';
import 'package:intl/intl.dart';

class TodoTile extends StatefulWidget {
  final ToDo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onPickImage;

  const TodoTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
    required this.onPickImage,
  });

  @override
  State<TodoTile> createState() => _TodoTileState();
}

class _TodoTileState extends State<TodoTile>
    with SingleTickerProviderStateMixin {
  double tilt = 0;
  late AnimationController fadeController;
  late Animation<double> fadeAnim;

  @override
  void initState() {
    super.initState();
    fadeController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    fadeAnim = CurvedAnimation(parent: fadeController, curve: Curves.easeOut);
    fadeController.forward();
  }

  @override
  void dispose() {
    fadeController.dispose();
    super.dispose();
  }

  Color priorityColor(String p) {
    switch (p) {
      case "High":
        return Colors.redAccent;
      case "Medium":
        return Colors.orangeAccent;
      default:
        return Colors.green;
    }
  }

  Color categoryColor(String? name) {
    final item = Categories.list.firstWhere(
      (c) => c["name"] == name,
      orElse: () => {"color": Colors.grey},
    );
    return item["color"];
  }

  /// ---------- DATUMFORMATERING ----------
  String formatDate(DateTime date) {
    return DateFormat("EEEE, d MMM yyyy").format(date); // Friday, 14 Feb 2025
  }

  String formatTime(DateTime date) {
    return DateFormat("HH:mm").format(date); // 14:30
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnim,
      child: Listener(
        onPointerMove: (e) => setState(() {
          tilt = (e.delta.dx / 30).clamp(-4, 4);
        }),
        onPointerUp: (_) => setState(() => tilt = 0),

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(tilt * 0.02),

          child: Glass(
            blur: 22,
            opacity: 0.18,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          value: widget.todo.completed,
                          activeColor: Colors.black,
                          onChanged: (_) => widget.onToggle(),
                        ),
                      ),

                      Expanded(
                        child: Text(
                          widget.todo.task,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            decoration: widget.todo.completed
                                ? TextDecoration.lineThrough
                                : null,
                            color: Colors.black87,
                          ),
                        ),
                      ),

                      IconButton(
                        icon: const Icon(Icons.upload, size: 22),
                        onPressed: widget.onPickImage,
                      ),

                      IconButton(
                        icon: Icon(Icons.delete_outline,
                            size: 24, color: Colors.red.shade400),
                        onPressed: widget.onDelete,
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// ---------- CATEGORY + PRIORITY ----------
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: categoryColor(widget.todo.category)
                              .withOpacity(0.25),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(widget.todo.category,
                            style: const TextStyle(fontSize: 12)),
                      ),

                      const SizedBox(width: 10),

                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: priorityColor(widget.todo.priority),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          widget.todo.priority,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// ---------- DATUM & TID (NYTILLAGT) ----------
                  if (widget.todo.date != null)
                    Row(
                      children: [
                        const Icon(Icons.event, size: 18, color: Colors.black54),
                        const SizedBox(width: 6),
                        Text(
                          formatDate(widget.todo.date!),
                          style: const TextStyle(
                              fontSize: 13, color: Colors.black87),
                        ),
                        const SizedBox(width: 14),
                        const Icon(Icons.access_time,
                            size: 18, color: Colors.black54),
                        const SizedBox(width: 6),
                        Text(
                          formatTime(widget.todo.date!),
                          style: const TextStyle(
                              fontSize: 13, color: Colors.black87),
                        ),
                      ],
                    ),

                  if (widget.todo.imagePath != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.file(
                          File(widget.todo.imagePath!),
                          height: 140,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
