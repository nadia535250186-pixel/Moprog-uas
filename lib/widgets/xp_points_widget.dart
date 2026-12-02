import 'package:flutter/material.dart';
import 'package:uas_moprog/utils/result_translations.dart';

class XpPointsWidget extends StatelessWidget {
  final int earnedXp;
  final String languageCode;

  const XpPointsWidget({
    super.key,
    required this.earnedXp,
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
                Icons.bolt,
                color: Colors.amber,
                size: 40,
              ),

              Text(
                ResultTranslations.getText(languageCode, 'xp'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                earnedXp.toString(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}