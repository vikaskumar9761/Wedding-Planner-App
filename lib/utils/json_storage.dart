import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/checklist_item.dart';

class JsonStorage {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/checklist.json');
  }

  Future<List<ChecklistItem>> readChecklist() async {
    try {
      final file = await _localFile;
      if (!await file.exists()) return [];
      final contents = await file.readAsString();
      List<dynamic> jsonData = json.decode(contents);
      return jsonData.map((e) => ChecklistItem.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> writeChecklist(List<ChecklistItem> items) async {
    final file = await _localFile;
    final data = json.encode(items.map((e) => e.toJson()).toList());
    await file.writeAsString(data);
  }
}
