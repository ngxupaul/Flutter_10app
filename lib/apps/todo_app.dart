import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoAppScreen extends StatefulWidget {
  const TodoAppScreen({super.key});

  @override
  State<TodoAppScreen> createState() => _TodoAppScreenState();
}

class _TodoAppScreenState extends State<TodoAppScreen> {
  final TextEditingController _controller = TextEditingController();
  List<_TodoItem> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString('todos_v1');
    if (jsonStr != null) {
      final List list = json.decode(jsonStr) as List;
      setState(() {
        _items = list
            .map((e) => _TodoItem(
                  title: e['title'] as String,
                  completed: e['completed'] as bool,
                ))
            .toList();
      });
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'todos_v1',
      json.encode(_items
          .map((e) => {'title': e.title, 'completed': e.completed})
          .toList()),
    );
  }

  void _addItem() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _items.insert(0, _TodoItem(title: text));
      _controller.clear();
    });
    _save();
  }

  void _toggle(int index, bool? value) {
    setState(() {
      _items[index] =
          _items[index].copyWith(completed: value ?? !_items[index].completed);
    });
    _save();
  }

  void _delete(int index) {
    setState(() {
      _items.removeAt(index);
    });
    _save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo App (Local State)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Add a task',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return Dismissible(
                  key: ValueKey(item.title + index.toString()),
                  background: Container(color: Colors.redAccent),
                  onDismissed: (_) => _delete(index),
                  child: CheckboxListTile(
                    value: item.completed,
                    onChanged: (v) => _toggle(index, v),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        decoration: item.completed
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TodoItem {
  final String title;
  final bool completed;
  const _TodoItem({required this.title, this.completed = false});

  _TodoItem copyWith({String? title, bool? completed}) => _TodoItem(
        title: title ?? this.title,
        completed: completed ?? this.completed,
      );
}


