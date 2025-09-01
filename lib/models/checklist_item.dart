class ChecklistItem {
  String task;
  bool isDone;

  ChecklistItem({required this.task, this.isDone = false});

  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      task: json['task'],
      isDone: json['isDone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'task': task,
      'isDone': isDone,
    };
  }
}
