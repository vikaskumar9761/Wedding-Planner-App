import 'package:flutter/material.dart';
import '../utils/checklist_helpers.dart';

///  Function to show BottomSheet for adding a new Task
Future<void> showAddTaskSheet({
  required BuildContext context,
  required Function(
      String title,
      String description,
      String priority,
      DateTime? reminderAt,
      ) onAdd, // Callback function to handle task add
}) async {
  // Controllers for title & description fields
  final controller = TextEditingController();
  final descController = TextEditingController();

  // Default values
  String selectedPriority = 'Medium'; // Default priority
  DateTime? reminderAt; // Reminder time (optional)

  // Show bottom sheet
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Allows keyboard to push content up
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom, // Space for keyboard
          left: 16,
          right: 16,
          top: 20,
        ),
        child: StatefulBuilder(
          builder: (ctx, setLocal) {
            return Wrap(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// 🔹 Sheet Title
                    const Text(
                      "Add New Task",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// 🔹 Task Title Field
                    TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: "Task title",
                        prefixIcon: Icon(Icons.task),
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// 🔹 Task Description Field
                    TextField(
                      controller: descController,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        hintText: "Description (optional)",
                        prefixIcon: Icon(Icons.note),
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// 🔹 Priority Dropdown + Reminder Button
                    Row(
                      children: [
                        const Text("Priority: "),
                        const SizedBox(width: 12),

                        /// Dropdown for Priority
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

                        /// Reminder Button (DateTime Picker)
                        TextButton.icon(
                          onPressed: () async {
                            final picked = await pickDateTime(context);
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

                    const SizedBox(height: 12),

                    /// 🔹 Add Task Button
                    ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text("Add Task"),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        final title = controller.text.trim();
                        if (title.isEmpty) return; // Prevent empty title

                        // Call parent callback with task details
                        onAdd(
                          title,
                          descController.text.trim(),
                          selectedPriority,
                          reminderAt,
                        );

                        // Close bottom sheet
                        Navigator.pop(context);
                      },
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
