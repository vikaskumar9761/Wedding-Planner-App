import 'package:flutter/material.dart';
import '../models/enhanced_item.dart';
import '../utils/checklist_helpers.dart';

/// 📝 Single Checklist Card widget
/// - Shows task title, description, reminder, priority, status
/// - Supports toggle, edit, and delete actions
class ChecklistCard extends StatelessWidget {
  final EnhancedItem item;
  final VoidCallback onToggle;  //  Called when user taps the card
  final VoidCallback onEdit;    //  Called when user presses Edit button
  final VoidCallback onDelete;  //  Called on long press (delete action)

  const ChecklistCard({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    // Format all dates safely (null-safe handling inside helper)
    final formattedUpdated = formatDateTimeSafe(item.updatedAt);
    final formattedCompleted = formatDateTimeSafe(item.completedAt);
    final formattedReminder = formatDateTimeSafe(item.reminderAt);

    return GestureDetector(
      onLongPress: onDelete, //  Long press deletes the card
      onTap: onToggle,       //  Tap toggles between Done/Pending
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

          ///  Left side column (priority dot + status icon)
          leading: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //  Small dot showing priority color
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: priorityColor(item.priority), // helper gives color
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 8),
              // Checkbox-like animated icon (currently commented)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (ch, anim) => ScaleTransition(scale: anim, child: ch),
                // Example usage:
                // child: item.base.isDone
                //     ? const Icon(Icons.check_circle, color: Colors.green, key: ValueKey('done'))
                //     : const Icon(Icons.radio_button_unchecked, color: Colors.grey, key: ValueKey('pending')),
              ),
            ],
          ),

          /// 🏷 Title Row (Task name)
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.base.task, // Task name
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  // Strike-through if completed
                  decoration: item.base.isDone ? TextDecoration.lineThrough : null,
                  color: item.base.isDone ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          ///  Subtitle Section (description, timestamps, reminder, priority, status)
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✍ Description (only show if available)
              if (item.description.isNotEmpty)
                Text(
                  "📝 ${item.description}",
                  maxLines: 1, //  only one line
                  overflow: TextOverflow.ellipsis, //  add "..." if too long

                ),

              // ⏱ Updated / Completed timestamp + Reminder info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.base.isDone
                        ? 'Completed: $formattedCompleted'
                        : 'Last updated: $formattedUpdated',
                    style: const TextStyle(
                      fontSize: 9,

                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  // ⏰ Reminder (if set)
                  if (item.reminderAt != null) ...[
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.alarm, size: 10),
                        const SizedBox(width: 6),
                        Text(
                          'Reminder: $formattedReminder',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 2),

              //  Priority & Status Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Priority text with color
                  Text(
                    'Priority: ${item.priority}',
                    style: TextStyle(
                      color: priorityColor(item.priority),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  // Status indicator
                  Text(
                    item.base.isDone ? '✅ Successful' : '⏳ Pending',
                    style: TextStyle(
                      color: item.base.isDone ? Colors.green : Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),

          /// ✏ Edit button (right side)
          trailing: IconButton(
            icon: const Icon(Icons.edit, color: Colors.blueAccent),
            onPressed: onEdit,
          ),
        ),
      ),
    );
  }
}
