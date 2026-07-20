// add_task_page.dart
// Page for adding a new task or editing an existing one.

import 'package:flutter/material.dart';
import 'task.dart';

class AddTaskPage extends StatefulWidget {
  final Task? taskToEdit; // if this is not null, we are editing
  final bool german; // true = show German text, false = show Persian

  const AddTaskPage({super.key, this.taskToEdit, required this.german});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final titleController = TextEditingController();
  final locationController = TextEditingController();
  String priority = 'medium';

  @override
  void initState() {
    super.initState();
    // if editing, fill in the old values
    if (widget.taskToEdit != null) {
      titleController.text = widget.taskToEdit!.title;
      locationController.text = widget.taskToEdit!.location;
      priority = widget.taskToEdit!.priority;
    }
  }

  @override
  Widget build(BuildContext context) {
    bool de = widget.german;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.taskToEdit == null
            ? (de ? 'Neue Aufgabe' : 'کار جدید')
            : (de ? 'Aufgabe bearbeiten' : 'ویرایش کار')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: de ? 'Titel' : 'عنوان',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: locationController,
              decoration: InputDecoration(
                labelText: de ? 'Ort (optional)' : 'مکان (اختیاری)',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.place_outlined),
              ),
            ),
            const SizedBox(height: 16),
            Text(de ? 'Priorität:' : 'اولویت:'),
            const SizedBox(height: 6),
            // simple dropdown, easier than a fancy segmented button
            DropdownButton<String>(
              value: priority,
              isExpanded: true,
              items: [
                DropdownMenuItem(value: 'low', child: Text(de ? 'Niedrig' : 'کم')),
                DropdownMenuItem(value: 'medium', child: Text(de ? 'Mittel' : 'متوسط')),
                DropdownMenuItem(value: 'high', child: Text(de ? 'Hoch' : 'زیاد')),
              ],
              onChanged: (value) {
                setState(() {
                  priority = value!;
                });
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isEmpty) {
                  // don't save empty tasks
                  return;
                }
                Task result = Task(
                  id: widget.taskToEdit?.id ??
                      DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleController.text.trim(),
                  location: locationController.text.trim(),
                  priority: priority,
                  done: widget.taskToEdit?.done ?? false,
                );
                Navigator.pop(context, result);
              },
              child: Text(de ? 'Speichern' : 'ذخیره'),
            ),
          ],
        ),
      ),
    );
  }
}
