import 'package:flutter/material.dart';
import 'package:noteapp/core/theme/app_color.dart';
import 'package:noteapp/feature/logic/providers/note_provider.dart';
import 'package:noteapp/feature/presentation/widget/custom_app_bar.dart';
import 'package:noteapp/feature/presentation/widget/custom_floating_action_buttom.dart';
import 'package:noteapp/feature/presentation/widget/item_note_listview.dart';
import 'package:noteapp/feature/presentation/widget/no_notes.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 204, 255),
      body: Column(
        children: [
          CustomAppBar(title: " ملاحظاتي"),
          Consumer<NoteProvider>(
            builder: (context, provider, child) {
        
              if (provider.notes.isEmpty) {
                return const Expanded(child: NoNotes());
              }

              return Expanded(child: ItemNoteListview());
            },
          ),
        ],
      ),
      floatingActionButton: CustomFloatingActionButtom(),
    );
  }
}