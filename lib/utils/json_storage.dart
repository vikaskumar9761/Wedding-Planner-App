import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/enhanced_item.dart';

/// 🔹 JsonStorage
/// Local storage utility class that saves & loads checklist data
/// using `SharedPreferences` (stores data in key-value format).
class JsonStorage {
  // Key under which checklist items will be stored in SharedPreferences
  static const _keyChecklist = 'checklist_items';

  /// ✍️ Save Checklist
  /// - Takes a list of [EnhancedItem]
  /// - Converts it into JSON string
  /// - Saves it in SharedPreferences
  Future<void> writeChecklist(List<EnhancedItem> items) async {
    final prefs = await SharedPreferences.getInstance();

    // Convert EnhancedItem list → Map → JSON string
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());

    // Save JSON string in local storage
    await prefs.setString(_keyChecklist, encoded);
  }

  /// 📖 Read Checklist
  /// - Fetches JSON string from SharedPreferences
  /// - Decodes it back into a List of [EnhancedItem]
  /// - Returns empty list if nothing was saved
  Future<List<EnhancedItem>> readChecklist() async {
    final prefs = await SharedPreferences.getInstance();

    // Get raw JSON string (if available)
    final raw = prefs.getString(_keyChecklist);

    // If no data found → return empty list
    if (raw == null) return [];

    // Decode JSON string back to List<dynamic>
    final decoded = jsonDecode(raw) as List<dynamic>;

    // Convert each JSON object → EnhancedItem instance
    return decoded.map((e) => EnhancedItem.fromJson(e)).toList();
  }
}
