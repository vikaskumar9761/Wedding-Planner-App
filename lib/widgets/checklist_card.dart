import 'package:flutter/material.dart';
import '../models/enhanced_item.dart';
import '../utils/checklist_helpers.dart';

class ChecklistCard extends StatelessWidget {
  final EnhancedItem item;
  final VoidCallback onToggle;     // when the user tap
  final VoidCallback onEdit;       // edit button
  final VoidCallback onDelete;     // long press or swipe delete

  const ChecklistCard({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final formattedUpdated = formatDateTimeSafe(item.updatedAt);
    final formattedCompleted = formatDateTimeSafe(item.completedAt);
    final formattedReminder = formatDateTimeSafe(item.reminderAt);

    return GestureDetector(
      onLongPress: onDelete,
      onTap: onToggle,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Priority dot
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: priorityColor(item.priority),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 8),
              // Checkbox-like icon
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (ch, anim) => ScaleTransition(scale: anim, child: ch),
                //child: item.base.isDone
                //    ? const Icon(Icons.check_circle, color: Colors.green, key: ValueKey('done'))
                //    : const Icon(Icons.radio_button_unchecked, color: Colors.grey, key: ValueKey('pending')),
              ),
            ],
          ),

          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.base.task,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  decoration: item.base.isDone ? TextDecoration.lineThrough : null,
                  color: item.base.isDone ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),

            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (item.description.isNotEmpty)
                Text(
                  item.description,
                  maxLines: 1,                   // ✅ only one line
                  overflow: TextOverflow.ellipsis, // ✅ add "..." when long
                  style: const TextStyle(color: Colors.black54),
                ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.base.isDone
                        ? 'Completed: $formattedCompleted'
                        : 'Last updated: $formattedUpdated',
                    style: const TextStyle(fontSize: 9, color: Colors.black87,fontWeight: FontWeight.w700),
                  ),
                  if (item.reminderAt != null) ...[
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.alarm, size: 10 ),
                        const SizedBox(width: 6),
                        Text('Reminder: $formattedReminder', style: const TextStyle(fontSize: 10)),

                      ],
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Priority: ${item.priority}',
                    style: TextStyle(
                      color: priorityColor(item.priority),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    item.base.isDone ? '✅ Successful' : '⏳ Pending',
                    style: TextStyle(color: item.base.isDone ? Colors.green : Colors.red, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          trailing: IconButton(
            icon: const Icon(Icons.edit, color: Colors.blueAccent),
            onPressed: onEdit,
          ),
        ),
      ),
    );
  }
}
