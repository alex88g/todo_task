// lib/pages/todo_page.dart

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/todo_database.dart';
import '../data/todo_model.dart';
import '../utils/categories.dart';
import '../widgets/todo_tile.dart';
import '../widgets/dashboard.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final ToDoDatabase db = ToDoDatabase();
  final TextEditingController controller = TextEditingController();

  List<ToDo> tasks = [];
  String selectedCategory = "Work";
  String selectedPriority = "Low";
  DateTime? selectedDate;

  final List<String> priorities = ["Low", "Medium", "High"];
  String sortOption = "Newest";

  /// REAL-TIME CLOCK
  late Timer timer;
  DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();
    loadTasks();

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => now = DateTime.now());
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  /// LOAD TASKS
  Future<void> loadTasks() async {
    final loaded = await db.loadTasks();
    setState(() => tasks = _applySorting(loaded));
  }

  /// SORTING LOGIC
  List<ToDo> _applySorting(List<ToDo> list) {
    List<ToDo> t = [...list];

    switch (sortOption) {
      case "A–Z":
        t.sort((a, b) => a.task.compareTo(b.task));
        break;

      case "Z–A":
        t.sort((a, b) => b.task.compareTo(a.task));
        break;

      case "Completed":
        t.sort((a, b) => (b.completed ? 1 : 0) - (a.completed ? 1 : 0));
        break;

      default:
        t.sort((a, b) => (b.id ?? 0) - (a.id ?? 0));
        break;
    }

    return t;
  }

  /// ADD TASK  ✅ FIXED WITH DATE PARAMETER
  Future<void> addTask() async {
    final text = controller.text.trim();
    if (text.isEmpty || selectedDate == null) return;

    await db.addTask(
      text,
      selectedCategory,
      selectedPriority,
      selectedDate!, // ← REQUIRED
    );

    controller.clear();
    selectedCategory = "Work";
    selectedPriority = "Low";
    selectedDate = null;

    Navigator.pop(context);
    loadTasks();
  }

  /// PICK IMAGE
  Future<void> pickImage(ToDo todo) async {
    final picker = ImagePicker();
    final XFile? img = await picker.pickImage(source: ImageSource.gallery);

    if (img == null) return;

    final dir = await db.getImageDirectory();
    final newFile = await File(img.path).copy("${dir.path}/${img.name}");

    await db.updateImage(todo.id!, newFile.path);

    loadTasks();
  }

  /// --- ADD TASK SHEET ---
  void openAddTaskSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 22,
            right: 22,
            top: 22,
          ),
          child: StatefulBuilder(builder: (context, setSheet) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Create New Task",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),

                  TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Task name",
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// CATEGORY
                  Wrap(
                    spacing: 8,
                    children: Categories.list.map((c) {
                      final selected = c["name"] == selectedCategory;
                      return ChoiceChip(
                        label: Text(c["name"]),
                        selected: selected,
                        selectedColor: c["color"].withOpacity(0.3),
                        onSelected: (_) => setSheet(() => selectedCategory = c["name"]),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),

                  /// PRIORITY
                  Wrap(
                    spacing: 8,
                    children: priorities.map((p) {
                      final selected = p == selectedPriority;
                      final color = p == "High"
                          ? Colors.red
                          : p == "Medium"
                              ? Colors.orange
                              : Colors.green;

                      return ChoiceChip(
                        label: Text(p),
                        selected: selected,
                        selectedColor: color.withOpacity(0.25),
                        onSelected: (_) => setSheet(() => selectedPriority = p),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),

                  /// DATE PICKER
                  GestureDetector(
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (date == null) return;

                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time == null) return;

                      final finalDate = DateTime(
                        date.year,
                        date.month,
                        date.day,
                        time.hour,
                        time.minute,
                      );

                      setSheet(() => selectedDate = finalDate);
                    },
                    child: Container(
                      height: 55,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        selectedDate == null
                            ? "Choose date & time"
                            : "${selectedDate!.day}/${selectedDate!.month} "
                                " ${selectedDate!.hour}:${selectedDate!.minute.toString().padLeft(2, '0')}",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: addTask,
                    child: const Text("Add Task"),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          }),
        );
      },
    );
  }

  /// ------------------------------------------
  /// UI
  /// ------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: openAddTaskSheet,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),

          /// --- DATE + CLOCK ---
          Padding(
            padding: const EdgeInsets.only(left: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${now.day}/${now.month}/${now.year}",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "${now.hour}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}",
                  style: const TextStyle(fontSize: 18, color: Colors.black54),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// DASHBOARD
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: DashboardHeader(tasks: tasks),
          ),

          const SizedBox(height: 20),

          /// SORTING
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: DropdownButton<String>(
              value: sortOption,
              isExpanded: true,
              underline: Container(),
              items: const [
                DropdownMenuItem(value: "Newest", child: Text("Newest first")),
                DropdownMenuItem(value: "A–Z", child: Text("Sort A–Z")),
                DropdownMenuItem(value: "Z–A", child: Text("Sort Z–A")),
                DropdownMenuItem(value: "Completed", child: Text("Completed")),
              ],
              onChanged: (v) {
                setState(() {
                  sortOption = v!;
                  tasks = _applySorting(tasks);
                });
              },
            ),
          ),

          const Divider(),

          /// TASK LIST
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 10, bottom: 100),
              children: tasks.map((t) {
                return TodoTile(
                  todo: t,
                  onToggle: () async {
                    await db.updateTask(t.id!, !t.completed);
                    loadTasks();
                  },
                  onDelete: () async {
                    await db.deleteTask(t.id!);
                    loadTasks();
                  },
                  onPickImage: () => pickImage(t),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
