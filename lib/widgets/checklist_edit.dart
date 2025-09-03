import 'package:flutter/material.dart';
import '../utils/checklist_helpers.dart';

/// Show Edit Task Dialog
Future<void> showEditTaskDialog({
  required BuildContext context,
  required String initialTitle,
  required String initialDescription,
  required String initialPriority,
  DateTime? initialReminder,
  required Function(
      String title,
      String description,
      String priority,
      DateTime? reminderAt,
      ) onSave,
}) async {
  // Controllers for task title & description
  final controller = TextEditingController(text: initialTitle);
  final descController = TextEditingController(text: initialDescription);

  // Track selected priority & reminder
  String selectedPriority = initialPriority;
  DateTime? reminderAt = initialReminder;

  // Show popup dialog
  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx2, setLocal) {
        return AlertDialog(
          title: const Text("Edit Task"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Task title input
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(hintText: "Task title"),
                ),
                const SizedBox(height: 8),

                /// Task description input
                TextField(
                  controller: descController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    hintText: "Description (optional)",
                  ),
                ),
                const SizedBox(height: 8),

                /// Priority dropdown
                Row(
                  children: [
                    const Text("Priority: "),
                    const SizedBox(width: 12),
                    DropdownButton<String>(
                      value: selectedPriority,
                      items: ['High', 'Medium', 'Low']
                          .map(
                            (p) => DropdownMenuItem(
                          value: p,
                          child: Text(p),
                        ),
                      )
                          .toList(),
                      onChanged: (v) =>
                          setLocal(() => selectedPriority = v ?? 'Medium'),
                    ),
                    const Spacer(),
                  ],
                ),

                /// Reminder date & time
                Row(
                  children: [
                    const Text("Time & Date"),
                    const SizedBox(width: 12),
                    TextButton.icon(
                      onPressed: () async {
                        // Pick date & time using helper
                        final picked = await pickDateTime(
                          context,
                          initial: reminderAt,
                        );
                        if (picked != null) {
                          setLocal(() => reminderAt = picked);
                        }
                      },
                      icon: const Icon(Icons.alarm),
                      label: Text(
                        reminderAt == null
                            ? "Set reminder"
                            : formatDateTimeSafe(reminderAt),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          /// Action buttons
          actions: [
            // Cancel → close dialog
            TextButton(
              onPressed: () => Navigator.pop(ctx2),
              child: const Text("Cancel"),
            ),

            // Save → validate title & call onSave callback
            ElevatedButton(
              onPressed: () {
                final title = controller.text.trim();
                if (title.isEmpty) return;
                onSave(
                  title,
                  descController.text.trim(),
                  selectedPriority,
                  reminderAt,
                );
                Navigator.pop(ctx2);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    ),
  );
}
