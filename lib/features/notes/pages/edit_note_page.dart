import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/custom_app_bar.dart';
import 'package:studdy_buddy/common/widgets/elevated_button.dart';
import 'package:studdy_buddy/common/widgets/page_background.dart';
import 'package:studdy_buddy/common/widgets/text_field.dart';
import 'package:studdy_buddy/features/notes/controllers/notes_controller.dart';
import 'package:studdy_buddy/features/notes/models/note_model.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class EditNotePage extends StatelessWidget {
  final Note note;
  const EditNotePage({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final TextEditingController titleController = TextEditingController(
      text: note.title,
    );

    final TextEditingController contentController = TextEditingController(
      text: note.content,
    );

    return Scaffold(
      backgroundColor: secondaryColor(context),
      appBar: CustomAppBar(
        title: Text(
          'Edit Note',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.apply(color: Colors.white),
        ),
        showActionIcon: false,
      ),
      body: Background(
        body: Column(
          spacing: 20,
          children: [
            SizedBox(
              height: 60,
              child: AppTextField(
                controller: titleController,
                hintText: 'Title',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.apply(color: Colors.black87),
              ),
            ),
            SizedBox(
              height: 300,
              child: AppTextField(
                controller: contentController,
                hintText: 'Note...',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.apply(color: Colors.black87),
              ),
            ),
            SizedBox(
              width: 200,
              height: 60,
              child: Expanded(
                child: AppElevatedButton(
                  onPressed: () async {
                    if (titleController.text.isNotEmpty &&
                        contentController.text.isNotEmpty) {
                      Note newNote = Note(
                        id: note.id,
                        topicId: note.topicId,
                        title: titleController.text,
                        content: contentController.text,
                        createdAt: DateTime.now(),
                      );

                      await context.read<NotesController>().updateNote(
                        context,
                        newNote,
                      );

                      Navigator.pop(context);
                    }
                  },
                  label: 'Save',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
