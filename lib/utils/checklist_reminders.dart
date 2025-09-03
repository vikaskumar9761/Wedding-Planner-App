import 'dart:async';
import 'package:flutter/material.dart';
import '../models/enhanced_item.dart';

/// ✅ Handles scheduling, showing, and cancelling reminders for checklist items.
/// Uses Timer to trigger reminders at specific times.
class ChecklistReminders {
  // Map to keep track of each reminder's timer
  // Key = EnhancedItem, Value = Timer object
  final Map<EnhancedItem, Timer> _timers = {};

  /// ⏰ Schedule a reminder for a given [EnhancedItem]
  /// - Cancels existing reminder (if any)
  /// - Sets a new Timer to show notification at `ei.reminderAt`
  void scheduleReminder(BuildContext context, EnhancedItem ei) {
    // Cancel old timer if it exists
    cancelReminder(ei);

    // If reminder time is not set → exit
    if (ei.reminderAt == null) return;

    // Calculate remaining time until reminder
    final diff = ei.reminderAt!.difference(DateTime.now());

    // If time is already past → do nothing
    if (diff.isNegative) return;

    // Create new Timer and store it in the map
    _timers[ei] = Timer(diff, () {
      // Check if context is still mounted (widget not disposed)
      if (context.mounted) {
        // Show a SnackBar notification when reminder triggers
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("⏰ Reminder: '${ei.base.task}'"),
            duration: const Duration(seconds: 6),

            // Add an action button ("Open") in the Snackbar
            action: SnackBarAction(
              label: 'Open',
              onPressed: () {
                // Show dialog with task details
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Reminder"),
                    content: Text("Don't forget: ${ei.base.task}\n\n${ei.description}"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      }
      // Remove the timer once it’s executed
      _timers.remove(ei);
    });
  }

  /// ❌ Cancel a reminder for a given [EnhancedItem]
  void cancelReminder(EnhancedItem ei) {
    _timers[ei]?.cancel(); // stop timer if running
    _timers.remove(ei); // remove from map
  }

  /// 🗑️ Cancel and clear all reminders (called on dispose)
  void dispose() {
    for (var t in _timers.values) {
      t.cancel();
    }
    _timers.clear();
  }
}
