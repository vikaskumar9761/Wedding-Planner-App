import 'dart:async';
import 'package:flutter/material.dart';
import '../models/checklist_item.dart';
import '../models/enhanced_item.dart';
import '../utils/json_storage.dart';
import '../widgets/checklist_add.dart';
import '../widgets/checklist_card.dart';
import '../widgets/checklist_confirm.dart';
import '../widgets/checklist_edit.dart';

import '../utils/checklist_helpers.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final JsonStorage storage = JsonStorage();
  List<EnhancedItem> items = [];

  // For reminder scheduling while app is alive:
  final Map<EnhancedItem, Timer> _reminderTimers = {};

  // Search & filter
  final TextEditingController _searchController = TextEditingController();
  String _filter = 'All'; // All / Pending / Successful

  @override
  void initState() {
    super.initState();
    _loadChecklist();
  }

  @override
  void dispose() {
    _searchController.dispose();
    // cancel timers
    for (var t in _reminderTimers.values) {
      t.cancel();
    }
    super.dispose();
  }


  Future<void> _loadChecklist() async {
    final savedItems = await storage.readChecklist(); // ✅ directly EnhancedItem
    if (savedItems.isEmpty) {
      final initial = [
        EnhancedItem(base: ChecklistItem(task: "Venue Booking")),
        EnhancedItem(base: ChecklistItem(task: "Photography")),
        EnhancedItem(base: ChecklistItem(task: "Catering")),
        EnhancedItem(base: ChecklistItem(task: "Mehendi")),
        EnhancedItem(base: ChecklistItem(task: "Sangeet")),
        EnhancedItem(base: ChecklistItem(task: "Honeymoon Booking")),
      ];
      await storage.writeChecklist(initial);
      items = initial;
    } else {
      items = savedItems;
    }

    for (var ei in items) {
      if (ei.reminderAt != null) _scheduleReminder(ei);
    }
    setState(() {});
  }

  Future<void> _saveBaseToStorage() async {
    await storage.writeChecklist(items); // ✅ full EnhancedItem list
  }


  // ---------- CRUD and operations ----------

  void _addItem({
    required String title,
    String description = '',
    String priority = 'Medium',
    DateTime? reminderAt,
  }) {
    final base = ChecklistItem(task: title);
    final enhanced = EnhancedItem(
      base: base,
      description: description,
      priority: priority,
      updatedAt: DateTime.now(),
      reminderAt: reminderAt,
    );
    setState(() {
      items.insert(0, enhanced);
    });
    _saveBaseToStorage();

    if (reminderAt != null) _scheduleReminder(enhanced);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("✅ '$title' added!")),
    );
  }

  void _editItem({
    required int index,
    required String title,
    required String description,
    required String priority,
    DateTime? reminderAt,
  }) {
    final ei = items[index];
    setState(() {
      ei.base.task = title;
      ei.description = description;
      ei.priority = priority;
      ei.reminderAt = reminderAt;
      ei.updatedAt = DateTime.now();
      if (ei.base.isDone) ei.completedAt = ei.completedAt ?? DateTime.now();
    });
    _saveBaseToStorage();
    _scheduleReminder(ei);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✏ Task updated")),
    );
  }

  void _toggleItem(int index) {
    final ei = items[index];
    setState(() {
      ei.base.isDone = !ei.base.isDone;
      ei.updatedAt = DateTime.now();
      if (ei.base.isDone) {
        ei.completedAt = DateTime.now();
      } else {
        ei.completedAt = null;
      }
    });
    _saveBaseToStorage();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ei.base.isDone
            ? "🎉 '${ei.base.task}' marked as Successful!"
            : "⏳ '${ei.base.task}' marked as Pending."),
      ),
    );
  }

  void _deleteItem(int index) {
    final removed = items.removeAt(index);
    _cancelReminder(removed);
    _saveBaseToStorage();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("🗑 '${removed.base.task}' deleted")),
    );
  }

  // ---------- Reminder scheduling (app-lifetime only) ----------
  void _scheduleReminder(EnhancedItem ei) {
    _cancelReminder(ei);
    if (ei.reminderAt == null) return;
    final now = DateTime.now();
    final when = ei.reminderAt!;
    final diff = when.difference(now);
    if (diff.isNegative) return; // already past
    final timer = Timer(diff, () {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("⏰ Reminder: '${ei.base.task}'"),
            duration: const Duration(seconds: 6),
          ),
        );
      }
      _reminderTimers.remove(ei);
    });
    _reminderTimers[ei] = timer;
  }

  void _cancelReminder(EnhancedItem ei) {
    final t = _reminderTimers[ei];
    if (t != null && t.isActive) {
      t.cancel();
    }
    _reminderTimers.remove(ei);
  }

  // ---------- Dialog calls ----------

  void _confirmToggle(int index) {
    final ei = items[index];
    showConfirmToggleDialog(
      context: context,
      taskName: ei.base.task,
      isCurrentlyDone: ei.base.isDone,
      onConfirmed: () => _toggleItem(index),
    );
  }

  void _confirmDelete(int index) {
    final ei = items[index];
    showConfirmDeleteDialog(
      context: context,
      taskName: ei.base.task,
      onConfirmed: () => _deleteItem(index),
    );
  }

  void showAddBottomSheet() {
    showAddTaskSheet(
      context: context,
      onAdd: (title, desc, priority, reminder) {
        _addItem(
          title: title,
          description: desc,
          priority: priority,
          reminderAt: reminder,
        );
      },
    );
  }

  void _showEditDialog(int index) {
    final ei = items[index];
    showEditTaskDialog(
      context: context,
      initialTitle: ei.base.task,
      initialDescription: ei.description,
      initialPriority: ei.priority,
      initialReminder: ei.reminderAt,
      onSave: (title, desc, priority, reminder) {
        _editItem(
          index: index,
          title: title,
          description: desc,
          priority: priority,
          reminderAt: reminder,
        );
      },
    );
  }

  // ---------- Build UI ----------

  @override
  Widget build(BuildContext context) {
    final total = items.length;
    final completed = items.where((e) => e.base.isDone).length;

    List<EnhancedItem> visible = items.where((e) {
      if (_filter == 'Pending' && e.base.isDone) return false;
      if (_filter == 'Successful' && !e.base.isDone) return false;
      return true;
    }).toList();

    final q = _searchController.text.trim().toLowerCase();
    if (q.isNotEmpty) {
      visible = visible
          .where((e) =>
      e.base.task.toLowerCase().contains(q) ||
          e.description.toLowerCase().contains(q))
          .toList();
    }

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            floating: true,
            snap: true,
            pinned: false,
            expandedHeight: 120, // height increase for progress bar
            title: const Text('Checklist'),
            actions: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => _showSearchBar(),
              ),
              PopupMenuButton<String>(
                onSelected: (v) => setState(() => _filter = v),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'All', child: Text('All')),
                  PopupMenuItem(value: 'Pending', child: Text('Pending')),
                  PopupMenuItem(value: 'Successful', child: Text('Successful')),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: const EdgeInsets.only(top: 70, left: 16, right: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(
                      value: total == 0 ? 0 : (completed / total),
                      color: completed == total && total > 0 ? Colors.green : Colors.blue,
                      backgroundColor: Colors.grey.shade300,
                      minHeight: 6,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "$completed / $total tasks completed",
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: items.isEmpty
            ? const Center(child: Text('No tasks yet — tap + to add.'))
            : ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: visible.length,
          itemBuilder: (context, idx) {
            final ei = visible[idx];
            final index = items.indexOf(ei);
            return ChecklistCard(
              item: ei,
              onToggle: () => _confirmToggle(index),
              onDelete: () => _confirmDelete(index),
              onEdit: () => _showEditDialog(index),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddBottomSheet,
        child: const Icon(Icons.add),
      ),
    );

  }

  // search bar overlay
  void _showSearchBar() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Search tasks'),
        content: TextField(
          controller: _searchController,
          decoration:
          const InputDecoration(hintText: 'Search by title or description'),
          onChanged: (_) => setState(() {}),
        ),
        actions: [
          TextButton(
            onPressed: () {
              _searchController.clear();
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text('Clear'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
