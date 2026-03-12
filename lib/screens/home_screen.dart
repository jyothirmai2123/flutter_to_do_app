import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/storage_service.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    tasks = await StorageService.loadTasks();
    setState(() {});
  }

  Color priorityColor(String p) {
    if (p == "High") return Colors.red.shade200;
    if (p == "Medium") return Colors.orange.shade200;
    return Colors.green.shade200;
  }

  void toggle(Task task) async {
    task.isCompleted = !task.isCompleted;
    task.completedAt = DateTime.now();
    await StorageService.saveTasks(tasks);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("My Tasks"),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        child: const Icon(Icons.add),
        onPressed: () async {

          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );

          if (result != null) {
            tasks.add(result);
            StorageService.saveTasks(tasks);
            setState(() {});
          }
        },
      ),

      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, i) {

          final task = tasks[i];

          return Card(
            color: priorityColor(task.priority),
            child: ListTile(

              title: Text(task.title),
              subtitle: Text(task.description),

              trailing: Checkbox(
                value: task.isCompleted,
                onChanged: (_) => toggle(task),
              ),
            ),
          );
        },
      ),
    );
  }
}