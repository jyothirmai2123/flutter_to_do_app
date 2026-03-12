import 'package:flutter/material.dart';
import '../models/task.dart';
import 'dart:math';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  final title = TextEditingController();
  final desc = TextEditingController();

  String priority = "Low";
  DateTime? date;

  void save() {

    final task = Task(
      id: Random().nextInt(99999).toString(),
      title: title.text,
      description: desc.text,
      priority: priority,
      dueDate: date ?? DateTime.now(),
    );

    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text("Add Task")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(

          children: [

            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: "Title"),
            ),

            TextField(
              controller: desc,
              decoration: const InputDecoration(labelText: "Description"),
            ),

            DropdownButton<String>(
              value: priority,
              items: const [
                DropdownMenuItem(value: "Low", child: Text("Low")),
                DropdownMenuItem(value: "Medium", child: Text("Medium")),
                DropdownMenuItem(value: "High", child: Text("High")),
              ],
              onChanged: (v) {
                setState(() {
                  priority = v!;
                });
              },
            ),

            ElevatedButton(
              child: const Text("Pick Deadline"),
              onPressed: () async {

                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                  initialDate: DateTime.now(),
                );

                setState(() {
                  date = picked;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: save,
              child: const Text("Save Task"),
            )
          ],
        ),
      ),
    );
  }
}