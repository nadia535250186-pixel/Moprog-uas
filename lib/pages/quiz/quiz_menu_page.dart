
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'complete_sentence_page.dart';
import 'multiple_choice_page.dart';
import 'translate_sentence_page.dart';
import 'word_meaning_page.dart';

import '../../providers/quiz_provider.dart';
import '../result_page.dart';

class QuizMenuPage extends StatefulWidget {
  const QuizMenuPage({super.key});

  @override
  State<QuizMenuPage> createState() => QuizMenuPageState();
}

class QuizMenuPageState extends State<QuizMenuPage> {
  Future<void> openQuiz(Widget page) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  Future<void> returnResult() async {
    final quizProvider = context.read<QuizProvider>();

    if (quizProvider.totalQuestions == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selesaikan quiz terlebih dahulu.'),
        ),
      );
      return;
    }

    final totalCorrect = quizProvider.totalCorrect;
    final totalIncorrect = quizProvider.totalWrong;
    final totalScore = quizProvider.score;
    final languageCode = quizProvider.selectedLanguage;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          languageCode: languageCode,
          totalCorrect: totalCorrect,
          totalIncorrect: totalIncorrect,
          totalScore: totalScore,
          earnedXp: 10,
          sessionId: 'quiz-${DateTime.now().microsecondsSinceEpoch}',
          progress: 1.0,
        ),
      ),
    );

    if (!mounted) return;

    quizProvider.resetResult();
  }

  @override
  Widget build(BuildContext context) {
    final quizProvider = context.watch<QuizProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan/Quiz'),
        actions: [
          TextButton(
            onPressed: returnResult,
            child: const Text(
              'Selesai',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih Bahasa latihan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              initialValue: quizProvider.selectedLanguage,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'en',
                  child: Text('English'),
                ),
                DropdownMenuItem(
                  value: 'jp',
                  child: Text('Jepang'),
                ),
                DropdownMenuItem(
                  value: 'kr',
                  child: Text('Korea'),
                ),
                DropdownMenuItem(
                  value: 'fr',
                  child: Text('Prancis'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  context.read<QuizProvider>().setLanguage(value);
                }
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Mulai Quiz',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            buildMenu(
              'Pilihan Ganda',
              const MultipleChoicePage(),
            ),
            buildMenu(
              'Tebak Arti Kata',
              const WordMeaningPage(),
            ),
            buildMenu(
              'Melengkapi Kalimat',
              const CompleteSentencePage(),
            ),
            buildMenu(
              'Terjemahkan Kalimat',
              const TranslateSentencePage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMenu(String title, Widget page) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        onPressed: () => openQuiz(page),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(22),
          backgroundColor: const Color.fromARGB(255, 96, 173, 36),
          foregroundColor: Colors.white,
        ),
        child: Text(title),
      ),
    );
  }
}
