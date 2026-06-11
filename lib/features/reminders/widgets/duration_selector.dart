import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/text_field.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class DurationSelector extends StatelessWidget {
  final TextEditingController durationController;
  const DurationSelector({super.key, required this.durationController});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 155 + durationController.text.length * 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              context.read<RemindersController>().setDuration(-10);
              durationController.text = context
                  .read<RemindersController>()
                  .duration
                  .toString();
            },
            style: IconButton.styleFrom(
              backgroundColor: secondaryColor(context),
            ),
            icon: Icon(Icons.remove, size: 20),
          ),
          SizedBox(
            width:
                (25 +
                        20 *
                            context
                                .watch<RemindersController>()
                                .duration
                                .toString()
                                .length)
                    .toDouble(),
            height: 50,
            child: AppTextField(
              controller: durationController,
              hintText: '',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.apply(color: Colors.black),
              readonly: true,
            ),
          ),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: secondaryColor(context),
            ),
            onPressed: () {
              context.read<RemindersController>().setDuration(10);
              durationController.text = context
                  .read<RemindersController>()
                  .duration
                  .toString();
            },
            icon: Icon(Icons.add, size: 20),
          ),
        ],
      ),
    );
  }
}
