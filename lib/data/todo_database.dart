// lib/data/todo_database.dart

import 'database_helper.dart';
import 'todo_model.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ToDoDatabase {
  final dbHelper = DatabaseHelper.instance;

  Future<List<ToDo>> loadTasks() async {
    final db = await dbHelper.database;
    final result = await db.query(DatabaseHelper.table);
    return result.map((e) => ToDo.fromMap(e)).toList();
  }

  Future<void> addTask(String task, String category, String priority, DateTime date) async {
    final db = await dbHelper.database;

    final todo = ToDo(
      task: task,
      completed: false,
      category: category,
      priority: priority,
      date: date,
    );

    await db.insert(DatabaseHelper.table, todo.toMap());
  }

  Future<void> updateTask(int id, bool completed) async {
    final db = await dbHelper.database;

    await db.update(
      DatabaseHelper.table,
      {"completed": completed ? 1 : 0},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<void> deleteTask(int id) async {
    final db = await dbHelper.database;

    await db.delete(
      DatabaseHelper.table,
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<void> updateImage(int id, String path) async {
    final db = await dbHelper.database;

    await db.update(
      DatabaseHelper.table,
      {"imagePath": path},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<Directory> getImageDirectory() async {
    return await getApplicationDocumentsDirectory();
  }
}
