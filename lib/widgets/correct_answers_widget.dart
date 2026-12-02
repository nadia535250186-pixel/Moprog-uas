import 'package:flutter/material.dart';
import 'package:uas_moprog/utils/result_translations.dart';

class CorrectAnswersWidget extends StatelessWidget {
  final int totalCorrect;
  final String languageCode;

  const CorrectAnswersWidget({
    super.key,
    required this.totalCorrect,
    required this.languageCode,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 179,
      child: Card(
        color: const Color(0xFFFFF7FC),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 40,
              ),

              Text(
                ResultTranslations.getText(languageCode, 'correct'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                totalCorrect.toString(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}