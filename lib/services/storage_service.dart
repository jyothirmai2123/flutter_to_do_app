import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/task.dart';

class StorageService {

  static Future<File> _getFile(String name) async {
    final dir = await getApplicationDocumentsDirectory();
    return File("${dir.path}/$name.json");
  }

  static Future<void> saveTasks(List<Task> tasks) async {
    final file = await _getFile("tasks");
    final data = tasks.map((t) => t.toJson()).toList();
    await file.writeAsString(jsonEncode(data));
  }

  static Future<List<Task>> loadTasks() async {
    try {
      final file = await _getFile("tasks");
      final content = await file.readAsString();
      List data = jsonDecode(content);
      return data.map((e) => Task.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  static Future<void> saveUser(Map user) async {
    final file = await _getFile("user");
    await file.writeAsString(jsonEncode(user));
  }

  static Future<Map?> loadUser() async {
    try {
      final file = await _getFile("user");
      final content = await file.readAsString();
      return jsonDecode(content);
    } catch (e) {
      return null;
    }
  }
}