import 'dart:async';
import 'package:flutter/material.dart';
import '../models/enhanced_item.dart';

class ChecklistReminders {
  final Map<EnhancedItem, Timer> _timers = {};

  void scheduleReminder(BuildContext context, EnhancedItem ei) {
    cancelReminder(ei);
    if (ei.reminderAt == null) return;
    final diff = ei.reminderAt!.difference(DateTime.now());
    if (diff.isNegative) return;

    _timers[ei] = Timer(diff, () {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("⏰ Reminder: '${ei.base.task}'"),
            duration: const Duration(seconds: 6),
            action: SnackBarAction(
              label: 'Open',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Reminder"),
                    content: Text("Don't forget: ${ei.base.task}\n\n${ei.description}"),
                    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))],
                  ),
                );
              },
            ),
          ),
        );
      }
      _timers.remove(ei);
    });
  }

  void cancelReminder(EnhancedItem ei) {
    _timers[ei]?.cancel();
    _timers.remove(ei);
  }

  void dispose() {
    for (var t in _timers.values) {
      t.cancel();
    }
    _timers.clear();
  }
}
