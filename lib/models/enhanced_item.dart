import 'checklist_item.dart';

class EnhancedItem {
  ChecklistItem base;
  String description;
  String priority;
  DateTime? updatedAt;
  DateTime? completedAt;
  DateTime? reminderAt;

  EnhancedItem({
    required this.base,
    this.description = '',
    this.priority = 'Medium',
    this.updatedAt,
    this.completedAt,
    this.reminderAt,
  });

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

  factory EnhancedItem.fromJson(Map<String, dynamic> json) {
    return EnhancedItem(
      base: ChecklistItem.fromJson(json['base']),
      description: json['description'] ?? '',
      priority: json['priority'] ?? 'Medium',
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      completedAt: json['completedAt'] != null ? DateTime.tryParse(json['completedAt']) : null,
      reminderAt: json['reminderAt'] != null ? DateTime.tryParse(json['reminderAt']) : null,
    );
  }
}
