class ChecklistItem {
  String task;
  bool isDone;

  ChecklistItem({
    required this.task,
    this.isDone = false,
  });

  /// Convert object → JSON
  Map<String, dynamic> toJson() => {
    'task': task,
    'isDone': isDone,
  };

  /// Convert JSON → object
  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      task: json['task'] ?? '',
      isDone: json['isDone'] ?? false,
    );
  }

  /// Create a copy with modifications (immutability helper)
  ChecklistItem copyWith({String? task, bool? isDone}) {
    return ChecklistItem(
      task: task ?? this.task,
      isDone: isDone ?? this.isDone,
    );
  }

  /// For better debugging
  @override
  String toString() => 'ChecklistItem(task: $task, isDone: $isDone)';

  /// Equality check
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChecklistItem &&
        other.task == task &&
        other.isDone == isDone;
  }

  @override
  int get hashCode => task.hashCode ^ isDone.hashCode;
}
