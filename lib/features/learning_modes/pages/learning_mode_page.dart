import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/back_button.dart';
import 'package:studdy_buddy/features/analytics/models/study_session_model.dart';
import 'package:studdy_buddy/features/flashcards/controllers/flashcard_controller.dart';
import 'package:studdy_buddy/features/learning_modes/widgets/learning_mode_tile.dart';
import 'package:studdy_buddy/features/learning_modes/models/topic_model.dart';
import 'package:studdy_buddy/features/flashcards/pages/flashcard_page.dart';
import 'package:studdy_buddy/features/notes/pages/notes_page.dart';
import 'package:studdy_buddy/features/quizzes/controllers/question_controller.dart';
import 'package:studdy_buddy/features/quizzes/pages/quiz_question_page.dart';
import 'package:studdy_buddy/data/services/study_services.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';
import 'package:uuid/uuid.dart';

class LearningModePage extends StatelessWidget {
  final Topic topic;
  const LearningModePage({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    StudySession studySession = StudySession(
      id: Uuid().v1(),
      topicId: topic.id,
      startTime: DateTime.now(),
      endTime: DateTime.now(),
      duration: 0,
    );
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: mainGradinet(context)),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: AppBackButton(
                      onTap: () async {
                        studySession.endTime = DateTime.now();
                        studySession.duration = studySession.endTime
                            .difference(studySession.startTime)
                            .inMinutes;
                        await context
                            .read<StudyBuddyServices>()
                            .addStudySession(studySession);
                        Navigator.pop(context);
                      },
                    ),
                  ),

                  Image.asset(
                    'assets/images/maths.png',
                    height: 100,
                    width: 100,
                  ),
                  Flexible(
                    child: Text(
                      topic.name,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  'How do you want to learn?',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              Spacer(flex: 1),
              LearningModeTile(
                icon: 'assets/images/quizzes.png',
                mode: 'Quizzes',
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (context) => CircularProgressIndicator(),
                  );

                  final questionList = await context
                      .read<StudyBuddyServices>()
                      .fetchQuizQuestions(topic.id);
                  Navigator.pop(context);
                  context.read<QuestionController>().gotoQuestion(0);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizQuestionPage(
                        topic: topic.id,
                        questionList: questionList,
                      ),
                    ),
                  );
                },
              ),
              LearningModeTile(
                icon: 'assets/images/flashcards.png',
                mode: 'FlashCards',
                onPressed: () async {
                  final cardList = await context
                      .read<StudyBuddyServices>()
                      .fetchFlashcards(topic.id);

                  context.read<FlashcardController>().gotoCard(0);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FlashCardPage(flashCards: cardList),
                    ),
                  );
                },
              ),
              LearningModeTile(
                icon: 'assets/images/notes.png',
                mode: 'Take Notes',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NotesPage(topicId: topic.id),
                    ),
                  );
                },
              ),

              Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
