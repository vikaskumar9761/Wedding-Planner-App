import 'package:flutter/material.dart';
import '../models/checklist_item.dart';
import '../utils/json_storage.dart';
import '../widgets/checklist_tile.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final JsonStorage storage = JsonStorage();
  List<ChecklistItem> items = [];

  @override
  void initState() {
    super.initState();
    _loadChecklist();
  }

  Future<void> _loadChecklist() async {
    final savedItems = await storage.readChecklist();
    if (savedItems.isEmpty) {
      // ✅ Load sample checklist first time
      items = [
        ChecklistItem(task: "Venue Booking"),
        ChecklistItem(task: "Photography"),
        ChecklistItem(task: "Catering"),
        ChecklistItem(task: "Mehendi"),
        ChecklistItem(task: "Sangeet"),
        ChecklistItem(task: "Honeymoon Booking"),
      ];
      await storage.writeChecklist(items);
    } else {
      items = savedItems;
    }
    setState(() {});
  }

  void _addItem(String task) {
    setState(() {
      items.add(ChecklistItem(task: task));
    });
    storage.writeChecklist(items);
  }

  void _toggleItem(int index) {
    setState(() {
      items[index].isDone = !items[index].isDone;
    });
    storage.writeChecklist(items);
  }

  void _deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });
    storage.writeChecklist(items);
  }

  void _editItem(int index, String newTask) {
    setState(() {
      items[index].task = newTask;
    });
    storage.writeChecklist(items);
  }

  void _showAddDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Task"),
        content: TextField(controller: controller, decoration: const InputDecoration(hintText: "Enter task")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                _addItem(controller.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(int index) {
    final controller = TextEditingController(text: items[index].task);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Task"),
        content: TextField(controller: controller, decoration: const InputDecoration(hintText: "Edit task")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                _editItem(index, controller.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) => ChecklistTile(
          item: items[index],
          onToggle: () => _toggleItem(index),
          onDelete: () => _deleteItem(index),
          onEdit: () => _showEditDialog(index),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
