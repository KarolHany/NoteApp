import 'package:flutter/material.dart';
import 'package:noteapp/core/theme/app_color.dart';
import 'package:noteapp/feature/presentation/widget/custom_text_form_feild.dart';
import 'package:provider/provider.dart';
import 'package:noteapp/feature/logic/providers/note_provider.dart';

class CustomNoteItem extends StatefulWidget {
  const CustomNoteItem({
    super.key, 
    required this.title,
    this.existingNote,
  });
  
  final String title;
  final dynamic existingNote;

  @override
  State<CustomNoteItem> createState() => _CustomNoteItemState();
}

class _CustomNoteItemState extends State<CustomNoteItem> {
  late TextEditingController _titleController;
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existingNote?.title ?? '');
    _noteController = TextEditingController(text: widget.existingNote?.content ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    final titleText = _titleController.text.trim();
    final contentText = _noteController.text.trim();

    // Validation
    if (titleText.isEmpty || contentText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter both title and content'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final noteProvider = Provider.of<NoteProvider>(context, listen: false);
    
    try {
      if (widget.existingNote != null) {
        // Update existing note
        await noteProvider.updateNote(
          title: titleText,
          content: contentText,
          note: widget.existingNote,
        );
      } else {
        // Add new note
        await noteProvider.addNote(
          title: titleText,
          content: contentText,
        );
      }
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.existingNote != null 
              ? 'Note updated successfully' 
              : 'Note saved successfully'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Navigate back
      Navigator.of(context).pop();
      
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving note: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 204, 255),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.primary,
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[500],
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextButton(
              onPressed: _saveNote,
              child: const Row(
                children: [
                  Icon(Icons.save, color: Colors.white),
                  SizedBox(width: 4),
                  Text("حفظ", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: CustomTextFormFeild(
                controller: _titleController,
                hintText: "العنوان",
                icon: Icons.title,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: TextField(
                controller: _noteController,
                decoration: const InputDecoration(
                  hintText: "اكتب ملاحظتك هنا...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                maxLines: null,
                expands: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}