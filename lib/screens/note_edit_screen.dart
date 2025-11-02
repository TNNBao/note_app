import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';

class NoteEditScreen extends StatefulWidget {
  final String? noteId;

  const NoteEditScreen({super.key, this.noteId});

  @override
  State<NoteEditScreen> createState() => _NoteEditScreenState();
}

class _NoteEditScreenState extends State<NoteEditScreen> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _content = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.noteId != null && _title.isEmpty) {
      final note = Provider.of<NoteProvider>(
        context,
        listen: false,
      ).findById(widget.noteId!);
      if (note != null && note.id.isNotEmpty) {
        _title = note.title;
        _content = note.content;
      }
    }
  }

  void _saveNote() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final provider = Provider.of<NoteProvider>(context, listen: false);
      if (widget.noteId == null) {
        provider.addNote(_title, _content);
      } else {
        provider.updateNote(widget.noteId!, _title, _content);
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.noteId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Note' : 'New Note'),
        actions: [
          IconButton(onPressed: _saveNote, icon: const Icon(Icons.save)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter a title' : null,
                onSaved: (value) => _title = value!,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: TextFormField(
                  initialValue: _content,
                  maxLines: null,
                  expands: true,
                  decoration: const InputDecoration(labelText: 'Content'),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Enter content' : null,
                  onSaved: (value) => _content = value!,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
