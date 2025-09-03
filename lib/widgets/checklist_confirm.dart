import 'package:flutter/material.dart';

/// 📌 Confirm dialog for toggling a task's status (Pending <-> Successful)
Future<void> showConfirmToggleDialog({
  required BuildContext context,
  required String taskName,       // Task ka naam (dialog me dikhane ke liye)
  required bool isCurrentlyDone,  // Abhi task complete hai ya pending
  required VoidCallback onConfirmed, // "Yes" dabane par callback execute hoga
}) async {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      // Title dynamically change hoga based on task status
      title: Text(isCurrentlyDone ? "Mark as Pending?" : "Mark as Successful?"),

      // Content me task name ke sath confirm message
      content: Text(
        isCurrentlyDone
            ? "Do you want to mark '$taskName' as Pending again?"
            : "Do you want to mark '$taskName' as Successful?",
      ),

      // Actions: Cancel & Yes
      actions: [
        //  Cancel button → just close dialog
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        // ✅ Yes button → close dialog & call callback
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context); // dialog band
            onConfirmed();          // callback execute
          },
          child: const Text("Yes"),
        ),
      ],
    ),
  );
}

///  Confirm dialog for deleting a task
Future<void> showConfirmDeleteDialog({
  required BuildContext context,
  required String taskName,        // Task ka naam
  required VoidCallback onConfirmed, // "Delete" dabane par callback execute hoga
}) async {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      // Static title for delete
      title: const Text("Delete Task?"),

      // Message with task name
      content: Text("Are you sure you want to delete '$taskName'?"),

      actions: [
        //  Cancel button → dialog close
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        // 🗑️ Delete button → red color + callback
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () {
            Navigator.pop(context); // dialog band
            onConfirmed();          // delete ka callback
          },
          child: const Text("Delete"),
        ),
      ],
    ),
  );
}
