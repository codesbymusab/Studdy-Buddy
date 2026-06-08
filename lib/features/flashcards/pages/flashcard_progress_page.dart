import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/custom_app_bar.dart';
import 'package:studdy_buddy/common/widgets/elevated_button.dart';
import 'package:studdy_buddy/common/widgets/number_card.dart';
import 'package:studdy_buddy/common/widgets/page_background.dart';
import 'package:studdy_buddy/features/flashcards/controllers/flashcard_controller.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class FlashcardProgressPage extends StatelessWidget {
  final List<bool> revealedCards;
  final VoidCallback onTap;
  const FlashcardProgressPage({
    super.key,
    required this.revealedCards,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    int revealedCount = 0;
    for (bool revealed in revealedCards) {
      if (revealed) {
        revealedCount++;
      }
    }
    return Scaffold(
      backgroundColor: secondaryColor(context),
      appBar: CustomAppBar(
        title: Text(
          '$revealedCount out of ${revealedCards.length} revealed',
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
                  for (int i = 0; i < revealedCards.length; i++)
                    NumberCard(
                      number: i + 1,
                      onPressed: () {
                        onTap();
                        context.read<FlashcardController>().gotoCard(i);
                        Navigator.pop(context);
                      },
                      color: revealedCards[i]
                          ? selectedTileColor(context)
                          : unselectedTileColor(context),
                    ),
                ],
              ),
              Spacer(),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: AppElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  label: 'Finish',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
