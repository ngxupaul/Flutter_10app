import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NotesProviderScreen extends StatelessWidget {
  const NotesProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NotesModel(),
      child: const _NotesScaffold(),
    );
  }
}

class _NotesScaffold extends StatelessWidget {
  const _NotesScaffold();

  @override
  Widget build(BuildContext context) {
    final model = context.watch<NotesModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Notes (Provider)')),
      body: ListView.separated(
        itemCount: model.notes.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final note = model.notes[index];
          return ListTile(
            title: Text(note.title.isEmpty ? 'Untitled' : note.title),
            subtitle: Text(
              note.content,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () async {
              final updated = await showDialog<_Note>(
                context: context,
                builder: (_) => _EditNoteDialog(note: note),
              );
              if (updated != null) model.update(index, updated);
            },
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => model.remove(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final created = await showDialog<_Note>(
            context: context,
            builder: (_) => const _EditNoteDialog(),
          );
          if (created != null) model.add(created);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EditNoteDialog extends StatefulWidget {
  final _Note? note;
  const _EditNoteDialog({this.note});

  @override
  State<_EditNoteDialog> createState() => _EditNoteDialogState();
}

class _EditNoteDialogState extends State<_EditNoteDialog> {
  late final TextEditingController _title =
      TextEditingController(text: widget.note?.title ?? '');
  late final TextEditingController _content =
      TextEditingController(text: widget.note?.content ?? '');

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.note == null ? 'New Note' : 'Edit Note'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _content,
            decoration: const InputDecoration(labelText: 'Content'),
            minLines: 3,
            maxLines: 6,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(
            context,
            _Note(title: _title.text.trim(), content: _content.text.trim()),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class NotesModel extends ChangeNotifier {
  final List<_Note> _notes = [];
  List<_Note> get notes => List.unmodifiable(_notes);

  void add(_Note note) {
    _notes.insert(0, note);
    notifyListeners();
  }

  void update(int index, _Note note) {
    _notes[index] = note;
    notifyListeners();
  }

  void remove(int index) {
    _notes.removeAt(index);
    notifyListeners();
  }
}

class _Note {
  final String title;
  final String content;
  const _Note({required this.title, required this.content});
}


