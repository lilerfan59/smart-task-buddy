// main.dart
// Smart Task Buddy - my Flutter course project.
// A simple to-do app with:
//  - add / edit / delete tasks
//  - priority (low/medium/high)
//  - optional location for each task
//  - German/Persian language switch
//  - saves tasks locally so they don't disappear when you close the app
//
// Made by Erfan Moradi

import 'package:flutter/material.dart';
import 'task.dart';
import 'add_task_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Task Buddy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Task> tasks = [];
  bool german = true; // start with German, user can switch to Persian
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadFromStorage();
  }

  Future<void> _loadFromStorage() async {
    List<Task> saved = await loadTasks();
    setState(() {
      tasks = saved;
      loading = false;
    });
  }

  void _openAddPage({Task? existing}) async {
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (context) => AddTaskPage(taskToEdit: existing, german: german),
      ),
    );

    if (result != null) {
      setState(() {
        // check if we are editing an existing task or adding a new one
        int index = tasks.indexWhere((t) => t.id == result.id);
        if (index != -1) {
          tasks[index] = result;
        } else {
          tasks.add(result);
        }
      });
      saveTasks(tasks);
    }
  }

  void _toggleDone(int index) {
    setState(() {
      tasks[index].done = !tasks[index].done;
    });
    saveTasks(tasks);
  }

  void _deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
    saveTasks(tasks);
  }

  Color _priorityColor(String p) {
    if (p == 'high') return Colors.red;
    if (p == 'low') return Colors.green;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(german ? 'Meine Aufgaben' : 'کارهای من'),
        actions: [
          // button to switch language - made it a bit more visible
          // since it's easy to miss otherwise
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  german = !german;
                });
              },
              icon: const Icon(Icons.language, color: Colors.white, size: 20),
              label: Text(
                german ? 'فارسی' : 'Deutsch',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : tasks.isEmpty
              ? Center(
                  child: Text(
                    german
                        ? 'Noch keine Aufgaben.\nTippe auf + zum Hinzufügen.'
                        : 'هنوز کاری اضافه نکردی.\nروی + بزن.',
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        onTap: () => _openAddPage(existing: task),
                        leading: Checkbox(
                          value: task.done,
                          onChanged: (_) => _toggleDone(index),
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.done ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: task.location.isNotEmpty
                            ? Text('${german ? "Ort" : "مکان"}: ${task.location}')
                            : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, size: 12, color: _priorityColor(task.priority)),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _deleteTask(index),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddPage(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
