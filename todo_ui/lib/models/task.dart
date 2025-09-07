
class Task {
  final String id;
  final String title;
  final String taskContent;
  final String status;
  final String deadline;

  Task({
    required this.id,
    required this.title,
    required this.taskContent,
    required this.status,
    required this.deadline,
  });

  // Factory to parse JSON → Task object
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      taskContent: json['taskContent'],
      status: json['status'],
      deadline: json['deadline'],
    );
  }

  // Convert Task → JSON (for API calls)
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "taskContent": taskContent,
      "status": status,
      "deadline": deadline,
    };
  }
}
