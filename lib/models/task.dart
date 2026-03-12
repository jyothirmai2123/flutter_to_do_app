class Task {
  String id;
  String title;
  String description;
  String priority;
  DateTime dueDate;
  bool isCompleted;
  DateTime? completedAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.dueDate,
    this.isCompleted = false,
    this.completedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "priority": priority,
      "dueDate": dueDate.toIso8601String(),
      "isCompleted": isCompleted,
      "completedAt": completedAt?.toIso8601String(),
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      priority: json["priority"],
      dueDate: DateTime.parse(json["dueDate"]),
      isCompleted: json["isCompleted"],
      completedAt:
          json["completedAt"] != null ? DateTime.parse(json["completedAt"]) : null,
    );
  }
}