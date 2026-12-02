
class ResultTranslations {
  static const Map<String, Map<String, String>> translations = {
    'en': {
      'title': 'Learning Results',
      'correct': 'Correct Answers',
      'incorrect': 'Incorrect Answers',
      'score': 'Final Score',
      'xp': 'XP Points',
      'progress': 'Learning Progress',
    },
    'ja': {
      'title': '学習結果',
      'correct': '正解',
      'incorrect': '不正解',
      'score': '最終スコア',
      'xp': 'XPポイント',
      'progress': '学習の進捗',
    },
    'ko': {
      'title': '학습 결과',
      'correct': '정답',
      'incorrect': '오답',
      'score': '최종 점수',
      'xp': 'XP 포인트',
      'progress': '학습 진행률',
    },
    'fr': {
      'title': 'Résultats d’apprentissage',
      'correct': 'Réponses correctes',
      'incorrect': 'Réponses incorrectes',
      'score': 'Score final',
      'xp': 'Points XP',
      'progress': 'Progression',
    },
  };

  static String getText(String languageCode, String key) {
    return translations[languageCode]?[key] ??
        translations['en']![key]!;
  }
}
