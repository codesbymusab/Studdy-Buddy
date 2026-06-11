import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/custom_app_bar.dart';
import 'package:studdy_buddy/common/widgets/elevated_button.dart';
import 'package:studdy_buddy/common/widgets/number_card.dart';
import 'package:studdy_buddy/common/widgets/page_background.dart';
import 'package:studdy_buddy/features/quizzes/controllers/question_controller.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class QuizProgressPage extends StatelessWidget {
  final List<String> selectedAnswers;
  final VoidCallback onSubmit;
  const QuizProgressPage({
    super.key,
    required this.selectedAnswers,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    int attemptedCount = 0;
    for (var answer in selectedAnswers) {
      if (answer.isNotEmpty) {
        attemptedCount++;
      }
    }
    return Scaffold(
      backgroundColor: secondaryColor(context),
      appBar: CustomAppBar(
        title: Text(
          '$attemptedCount out of ${selectedAnswers.length} attempted',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.apply(color: Colors.white),
        ),
        showActionIcon: false,
      ),
      body: Background(
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Wrap(
                children: [
                  for (int i = 0; i < selectedAnswers.length; i++)
                    NumberCard(
                      number: i + 1,
                      onPressed: () {
                        context.read<QuestionController>().gotoQuestion(i);
                        Navigator.pop(context);
                      },
                      color: selectedAnswers[i] != ''
                          ? selectedTileColor(context)
                          : unselectedTileColor(context),
                    ),
                ],
              ),
              Spacer(),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: AppElevatedButton(onPressed: onSubmit, label: 'Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
