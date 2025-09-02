import 'package:flutter/material.dart';
import '../utils/checklist_helpers.dart';

/// Show Add Task BottomSheet
Future<void> showAddTaskSheet({
  required BuildContext context,
  required Function(
      String title,
      String description,
      String priority,
      DateTime? reminderAt,
      )
  onAdd,
}) async {
  final controller = TextEditingController();
  final descController = TextEditingController();
  String selectedPriority = 'Medium';
  DateTime? reminderAt;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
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
                    const Text(
                      "Add New Task",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: "Task title",
                        prefixIcon: Icon(Icons.task),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: descController,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        hintText: "Description (optional)",
                        prefixIcon: Icon(Icons.note),
                      ),
                    ),
                    const SizedBox(height: 8),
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
                        if (title.isEmpty) return;
                        onAdd(
                          title,
                          descController.text.trim(),
                          selectedPriority,
                          reminderAt,
                        );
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
