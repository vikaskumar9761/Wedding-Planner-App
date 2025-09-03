import 'package:flutter/material.dart';
import '../models/checklist_item.dart';

/// ✅ ChecklistTile widget
/// Uses colors from weddingTheme / weddingDarkTheme via Theme.of(context)
class ChecklistTile extends StatelessWidget {
  final ChecklistItem item;
  final VoidCallback onToggle; // called when checkbox is toggled
  final VoidCallback onDelete; // called when delete is pressed
  final VoidCallback onEdit;   // called when edit is pressed

  const ChecklistTile({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    // 🎨 Access color scheme from current theme (light or dark)
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        //  Checkbox → pink (primary)
        leading: Checkbox(
          value: item.isDone,
          onChanged: (_) => onToggle(),
          activeColor: colors.primary, // pink from theme.dart
        ),

        //  Task title → strikes through if done
        title: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            decoration: item.isDone
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: item.isDone
                ? colors.outline // grey from theme
                : colors.onSurface, // normal text color from theme
            fontWeight: FontWeight.w500,
          ),
          child: Text(item.task),
        ),

        //  Edit & Delete buttons → Blue & Red from theme.dart
        trailing: Wrap(
          spacing: 6,
          children: [
            IconButton(
              onPressed: onEdit,
              icon: Icon(Icons.edit, color: colors.tertiary), // blue
              tooltip: "Edit task",
            ),
            IconButton(
              onPressed: onDelete,
              icon: Icon(Icons.delete, color: colors.error), // red
              tooltip: "Delete task",
            ),
          ],
        ),
      ),
    );
  }
}
