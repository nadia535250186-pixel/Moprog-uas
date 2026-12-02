import 'package:flutter/material.dart';
import 'package:uas_moprog/widgets/correct_answers_widget.dart';
import 'package:uas_moprog/widgets/incorrect_answers_widget.dart';
import 'package:uas_moprog/widgets/final_score_widget.dart';
import 'package:uas_moprog/widgets/xp_points_widget.dart';
import 'package:uas_moprog/widgets/learning_progress_widget.dart';
import 'package:uas_moprog/utils/result_translations.dart';

class ResultPage extends StatefulWidget {
  final String languageCode;
  final int totalCorrect;
  final int totalIncorrect;
  final int totalScore;
  final int earnedXp;
  final String sessionId;
  final double progress;

const ResultPage({
  super.key,
  this.languageCode = 'en',
  required this.totalCorrect,
  required this.totalIncorrect,
  required this.totalScore,
  required this.earnedXp,
  required this.sessionId,
  required this.progress,
})  : assert(totalCorrect >= 0),
      assert(totalIncorrect >= 0),
      assert(totalScore >= 0),
      assert(earnedXp >= 0),
      assert(sessionId != ''),
      assert(progress >= 0 && progress <= 1);

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {

@override
void initState() {
  super.initState();
   _prepareQuizXp();
}

  void _prepareQuizXp() {
    final earnedXp = widget.earnedXp;
    final sessionId = widget.sessionId;

    debugPrint('XP diperoleh: $earnedXp');
    debugPrint('Session ID: $sessionId');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FC),
      appBar: AppBar(
        title: Text(
          ResultTranslations.getText(widget.languageCode, 'title'),
        ),
      ),
      body: SingleChildScrollView(
  child: Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CorrectAnswersWidget(
              totalCorrect: widget.totalCorrect,
              languageCode: widget.languageCode,
            ),

            const SizedBox(width: 12),

            IncorrectAnswersWidget(
              totalIncorrect: widget.totalIncorrect,
              languageCode: widget.languageCode,
            ),
          ],
        ),

        const SizedBox(height: 12),

       Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FinalScoreWidget(
            totalScore: widget.totalScore,
            languageCode: widget.languageCode,
          ),

          const SizedBox(width: 12),

          XpPointsWidget(
            earnedXp: widget.earnedXp,
            languageCode: widget.languageCode,
          ),
        ]
       ),
        const SizedBox(height: 12),

          LearningProgressWidget(
            progress: widget.progress,
            languageCode: widget.languageCode,
       ),
      ],
    ),
  ),
),
);
}
}