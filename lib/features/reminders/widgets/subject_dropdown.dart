import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/data/services/study_services.dart';
import 'package:studdy_buddy/features/learning_modes/models/subject_model.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class SubjectDropdown extends StatelessWidget {
  final TextEditingController subjectController;
  const SubjectDropdown({super.key, required this.subjectController});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: context.read<StudyBuddyServices>().fetchSubjects(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.hasData) {
          List<Subject> subjects = asyncSnapshot.data!;
          return DropdownMenu(
            hintText: 'Choose..',
            controller: subjectController,
            width: 170,
            textStyle: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(color: Colors.black),

            inputDecorationTheme: InputDecorationTheme(
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              fillColor: Colors.white,
              filled: true,
            ),
            menuStyle: MenuStyle(
              backgroundColor: WidgetStatePropertyAll(secondaryColor(context)),
            ),
            dropdownMenuEntries: subjects
                .map(
                  (subject) => DropdownMenuEntry(
                    value: subject.id,
                    label: subject.name,
                    style: ButtonStyle(
                      foregroundColor: WidgetStatePropertyAll(
                        DeviceUtils.isDarkMode(context)
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                )
                .toList(),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
