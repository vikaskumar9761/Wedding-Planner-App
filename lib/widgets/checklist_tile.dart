import 'package:flutter/material.dart';
import '../models/checklist_item.dart';

class ChecklistTile extends StatelessWidget {
  final ChecklistItem item;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const ChecklistTile({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Checkbox(value: item.isDone, onChanged: (_) => onToggle()),
        title: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            decoration: item.isDone ? TextDecoration.lineThrough : TextDecoration.none,
            color: item.isDone ? Colors.grey : Colors.black,
            fontWeight: FontWeight.w500,
          ),
          child: Text(item.task),
        ),
        trailing: Wrap(
          spacing: 6,
          children: [
            IconButton(onPressed: onEdit, icon: const Icon(Icons.edit, color: Colors.blue)),
            IconButton(onPressed: onDelete, icon: const Icon(Icons.delete, color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
