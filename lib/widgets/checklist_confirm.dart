import 'package:flutter/material.dart';

/// Confirm dialog for toggle (mark pending/successful)
Future<void> showConfirmToggleDialog({
  required BuildContext context,
  required String taskName,
  required bool isCurrentlyDone,
  required VoidCallback onConfirmed,
}) async {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(isCurrentlyDone ? "Mark as Pending?" : "Mark as Successful?"),
      content: Text(isCurrentlyDone
          ? "Do you want to mark '$taskName' as Pending again?"
          : "Do you want to mark '$taskName' as Successful?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirmed();
          },
          child: const Text("Yes"),
        ),
      ],
    ),
  );
}

/// Confirm dialog for delete
Future<void> showConfirmDeleteDialog({
  required BuildContext context,
  required String taskName,
  required VoidCallback onConfirmed,
}) async {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text("Delete Task?"),
      content: Text("Are you sure you want to delete '$taskName'?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () {
            Navigator.pop(context);
            onConfirmed();
          },
          child: const Text("Delete"),
        ),
      ],
    ),
  );
}
