import 'checklist_item.dart';

/// ✅ EnhancedItem class
/// Ye ek wrapper hai `ChecklistItem` ke upar
/// Isme extra metadata store hota hai jaise description, priority, reminder, etc.
class EnhancedItem {
  /// Base checklist item (task text + isDone flag)
  ChecklistItem base;

  /// Extra description/details about the task
  String description;

  /// Priority of the task (Low, Medium, High)
  String priority;

  /// Last updated timestamp
  DateTime? updatedAt;

  /// Jab task complete hua uska timestamp
  DateTime? completedAt;

  /// Reminder time (agar user ne koi reminder set kiya ho)
  DateTime? reminderAt;

  /// Constructor with default values
  EnhancedItem({
    required this.base,
    this.description = '',
    this.priority = 'Medium',
    this.updatedAt,
    this.completedAt,
    this.reminderAt,
  });

  /// Convert EnhancedItem → JSON (for saving in storage)
  Map<String, dynamic> toJson() {
    return {
      'base': base.toJson(),
      'description': description,
      'priority': priority,
      'updatedAt': updatedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'reminderAt': reminderAt?.toIso8601String(),
    };
  }

  /// Convert JSON → EnhancedItem (for loading from storage)
  factory EnhancedItem.fromJson(Map<String, dynamic> json) {
    return EnhancedItem(
      base: ChecklistItem.fromJson(json['base']),
      description: json['description'] ?? '',
      priority: json['priority'] ?? 'Medium',
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.tryParse(json['completedAt'])
          : null,
      reminderAt: json['reminderAt'] != null
          ? DateTime.tryParse(json['reminderAt'])
          : null,
    );
  }
}
