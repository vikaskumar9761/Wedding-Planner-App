import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// 🎨 Return color based on priority string
Color priorityColor(String p) {
  switch (p) {
    case 'High': // High priority → Red
      return Colors.red;
    case 'Low': // Low priority → Green
      return Colors.green;
    default: // Medium / Others → Orange
      return Colors.orange;
  }
}

/// 📅 Safely format DateTime into string
/// Example Output:
///   05/09/2025
///   03:45 PM
String formatDateTimeSafe(DateTime? dt) {
  if (dt == null) return ''; // If no datetime → empty string
  try {
    // Try to format with intl package
    return DateFormat('\ndd/MM/yyyy \n hh:mm a').format(dt.toLocal());
  } catch (e) {
    // Fallback if formatting fails
    final d = dt.toLocal();
    return '${d.day}/${d.month}/${d.year} ${d.hour}:${d.minute}';
  }
}

/// 🕑 Show combined Date + Time picker
/// - First opens Date Picker
/// - Then opens Time Picker
/// Returns: `DateTime` with selected date & time OR null if cancelled
Future<DateTime?> pickDateTime(BuildContext ctx, {DateTime? initial}) async {
  final now = DateTime.now();

  // Show Date Picker
  final d = await showDatePicker(
    context: ctx,
    firstDate: now, // cannot pick past date
    initialDate: initial ?? now, // default to provided date or today
    lastDate: DateTime(now.year + 5), // up to 5 years ahead
  );
  if (d == null) return null; // If user cancels date

  // Show Time Picker
  final t = await showTimePicker(
    context: ctx,
    initialTime: TimeOfDay.fromDateTime(initial ?? now),
  );
  if (t == null) return null; // If user cancels time

  // Return combined DateTime
  return DateTime(d.year, d.month, d.day, t.hour, t.minute);
}
