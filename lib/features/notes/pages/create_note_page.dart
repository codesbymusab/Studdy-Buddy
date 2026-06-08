import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/custom_app_bar.dart';
import 'package:studdy_buddy/common/widgets/elevated_button.dart';
import 'package:studdy_buddy/common/widgets/text_field.dart';
import 'package:studdy_buddy/common/widgets/page_background.dart';
import 'package:studdy_buddy/features/notes/controllers/notes_controller.dart';
import 'package:studdy_buddy/features/notes/models/note_model.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';
import 'package:uuid/uuid.dart';

class CreateNotePage extends StatefulWidget {
  final String topicId;
  const CreateNotePage({super.key, required this.topicId});

  @override
  State<CreateNotePage> createState() => _CreateNotePageState();
}

class _CreateNotePageState extends State<CreateNotePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor(context),
      appBar: CustomAppBar(
        title: Text(
          'Add Note',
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
                controller: _titleController,
                hintText: 'Title',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.apply(color: Colors.black87),
              ),
            ),
            SizedBox(
              height: 300,
              child: AppTextField(
                controller: _contentController,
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
                    if (_titleController.text.isNotEmpty &&
                        _contentController.text.isNotEmpty) {
                      Note newNote = Note(
                        id: Uuid().v1(),
                        topicId: widget.topicId,
                        title: _titleController.text,
                        content: _contentController.text,
                        createdAt: DateTime.now(),
                      );

                      await context.read<NotesController>().addNote(
                        context,
                        newNote,
                      );
                      setState(() {
                        _titleController.clear();
                        _contentController.clear();
                      });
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
