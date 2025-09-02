// import 'dart:convert';
// import 'dart:io';
// import 'package:path_provider/path_provider.dart';
// import '../models/checklist_helpers.dart';
//
// class JsonStorage {
//   Future<String> get _localPath async {
//     final directory = await getApplicationDocumentsDirectory();
//     return directory.path;
//   }
//
//   Future<File> get _localFile async {
//     final path = await _localPath;
//     return File('$path/checklist.json');
//   }
//
//   Future<List<ChecklistItem>> readChecklist() async {
//     try {
//       final file = await _localFile;
//       if (!await file.exists()) return [];
//       final contents = await file.readAsString();
//       List<dynamic> jsonData = json.decode(contents);
//       return jsonData.map((e) => ChecklistItem.fromJson(e)).toList();
//     } catch (e) {
//       return [];
//     }
//   }
//
//   Future<void> writeChecklist(List<ChecklistItem> items) async {
//     final file = await _localFile;
//     final data = json.encode(items.map((e) => e.toJson()).toList());
//     await file.writeAsString(data);
//   }
// }
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/enhanced_item.dart';

class JsonStorage {
  static const _keyChecklist = 'checklist_items';

  Future<void> writeChecklist(List<EnhancedItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_keyChecklist, encoded);
  }

  Future<List<EnhancedItem>> readChecklist() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyChecklist);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => EnhancedItem.fromJson(e)).toList();
  }
}

// import 'dart:convert';
// import 'dart:io';
// import 'package:path_provider/path_provider.dart';
// import '../models/checklist_item.dart';
//
// class JsonStorage {
//   Future<String> get _localPath async {
//     final dir = await getApplicationDocumentsDirectory();
//     return dir.path;
//   }
//
//   Future<File> get _localFile async {
//     final path = await _localPath;
//     return File('$path/checklist.json');
//   }
//
//   Future<List<ChecklistItem>> readChecklist() async {
//     try {
//       final file = await _localFile;
//       if (!await file.exists()) return [];
//       final contents = await file.readAsString();
//       final List data = json.decode(contents);
//       return data.map((e) => ChecklistItem.fromJson(e)).toList();
//     } catch (_) {
//       return [];
//     }
//   }
//
//   Future<void> writeChecklist(List<ChecklistItem> items) async {
//     final file = await _localFile;
//     final data = json.encode(items.map((e) => e.toJson()).toList());
//     await file.writeAsString(data);
//   }
// }

