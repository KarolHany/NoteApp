// In shownoteoptions.dart
import 'package:flutter/material.dart';
import 'package:noteapp/feature/data/models/note_model.dart';
import 'package:noteapp/feature/presentation/widget/custom_note_item.dart';
import 'package:provider/provider.dart';
import 'package:noteapp/feature/logic/providers/note_provider.dart';

void showNoteOptions(BuildContext context, NoteModel note) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('تعديل'),
              onTap: () {
                Navigator.pop(context);
                // Navigate to edit screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomNoteItem(
                      title: "تعديل الملاحظة",
                      existingNote: note,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('حذف', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                _showDeleteDialog(context, note);
              },
            ),
          ],
        ),
      );
    },
  );
}

void _showDeleteDialog(BuildContext context, NoteModel note) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('حذف الملاحظة'),
      content: const Text('هل أنت متأكد من أنك تريد حذف هذه الملاحظة؟'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: () {
            final provider = Provider.of<NoteProvider>(context, listen: false);
            provider.deleteNote(note: note);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('تم حذف الملاحظة'),
                backgroundColor: Colors.green,
              ),
            );
          },
          child: const Text('حذف', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  );
}