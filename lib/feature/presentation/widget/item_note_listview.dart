import 'package:flutter/material.dart';
import 'package:noteapp/feature/presentation/widget/custom_note_item.dart';
import 'package:noteapp/feature/presentation/widget/item_note.dart';
import 'package:provider/provider.dart';
import 'package:noteapp/feature/logic/providers/note_provider.dart';

class ItemNoteListview extends StatelessWidget {
  const ItemNoteListview({super.key});

  @override
  Widget build(BuildContext context) {
    final noteProvider = Provider.of<NoteProvider>(context);
    
    return ListView.builder(
      itemCount: noteProvider.notes.length,
      itemBuilder: (context, index) {
        final note = noteProvider.notes[index];
        return ItemNote(
          note: note,
          onTap: () {
            // Navigate to edit note screen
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
        );
      },
    );
  }
}