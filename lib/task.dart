// Task.dart
// This file has the Task class. A task is one to-do item.
// I also put the save/load functions here so I don't need
// a separate "database" file for such a small app.

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Task {
  String id;
  String title;
  String location; // where the task is, e.g. "Supermarket". can be empty
  String priority; // "low", "medium" or "high"
  bool done;

  Task({
    required this.id,
    required this.title,
    this.location = '',
    this.priority = 'medium',
    this.done = false,
  });

  // convert Task to a Map so we can save it as JSON
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'location': location,
      'priority': priority,
      'done': done,
    };
  }

  // create a Task back from a Map
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      location: map['location'] ?? '',
      priority: map['priority'] ?? 'medium',
      done: map['done'] ?? false,
    );
  }
}

// I'm just saving everything as one JSON string in SharedPreferences.
// Probably not the "best practice" way but it works fine for this project.
const String tasksKey = 'my_tasks';

Future<List<Task>> loadTasks() async {
  final prefs = await SharedPreferences.getInstance();
  final String? data = prefs.getString(tasksKey);
  if (data == null) {
    return [];
  }
  List decoded = jsonDecode(data);
  return decoded.map((item) => Task.fromMap(item)).toList();
}

Future<void> saveTasks(List<Task> tasks) async {
  final prefs = await SharedPreferences.getInstance();
  String data = jsonEncode(tasks.map((t) => t.toMap()).toList());
  await prefs.setString(tasksKey, data);
}
