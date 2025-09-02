import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

Color priorityColor(String p) {
  switch (p) {
    case 'High':
      return Colors.red;
    case 'Low':
      return Colors.green;
    default:
      return Colors.orange;
  }
}

String formatDateTimeSafe(DateTime? dt) {
  if (dt == null) return '';
  try {
    return DateFormat('\ndd/MM/yyyy \n hh:mm a').format(dt.toLocal());
  } catch (e) {
    final d = dt.toLocal();
    return '${d.day}/${d.month}/${d.year} ${d.hour}:${d.minute}';
  }
}

Future<DateTime?> pickDateTime(BuildContext ctx, {DateTime? initial}) async {
  final now = DateTime.now();
  final d = await showDatePicker(
    context: ctx,
    firstDate: now,
    initialDate: initial ?? now,
    lastDate: DateTime(now.year + 5),
  );
  if (d == null) return null;
  final t = await showTimePicker(
    context: ctx,
    initialTime: TimeOfDay.fromDateTime(initial ?? now),
  );
  if (t == null) return null;
  return DateTime(d.year, d.month, d.day, t.hour, t.minute);
}
