class Task {
  final String id;
  final String name;
  final bool completed;

  Task({required this.id, required this.name, required this.completed});

  // this factory lets us easily make a Task object from firebase data
  factory Task.fromMap(String id, Map<String, dynamic> data) {
    return Task(
      id: id,
      name: data["name"] ?? "",
      completed: data["completed"] ?? false,
    );
  }
}
