import 'package:flutter/material.dart';
import 'package:uas_moprog/utils/result_translations.dart';

class LearningProgressWidget extends StatelessWidget {
  final double progress;
  final String languageCode;

  const LearningProgressWidget({
    super.key,
    required this.progress,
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
                Icons.trending_up,
                color: Colors.deepPurple,
                size: 40,
              ),

              Text(
                ResultTranslations.getText(languageCode, 'progress'),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}