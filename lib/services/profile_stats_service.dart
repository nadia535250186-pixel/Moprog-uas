import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileStatsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Memperbarui statistik setelah pengguna menyelesaikan pelajaran
  Future<void> completeLesson({int earnedXp = 10}) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User belum login');
    }

    if (earnedXp < 0) {
      throw Exception('XP tidak boleh negatif');
    }

    final userRef = _firestore
        .collection('users')
        .doc(user.uid);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(userRef);

      if (!snapshot.exists) {
        throw Exception('Data pengguna tidak ditemukan');
      }

      final data = snapshot.data() ?? {};

      final currentXp = (data['xp'] as num?)?.toInt() ?? 0;
      final completedLessons =
          (data['completedLessons'] as num?)?.toInt() ?? 0;

      final today = DateTime.now();
      final todayDate =
          '${today.year}-${today.month}-${today.day}';

      final lastStudyDate = data['lastStudyDate'] as String?;

      int currentStreak =
          (data['learningStreak'] as num?)?.toInt() ?? 0;

      if (lastStudyDate != todayDate) {
        final yesterday = today.subtract(
          const Duration(days: 1),
        );

        final yesterdayDate =
            '${yesterday.year}-${yesterday.month}-${yesterday.day}';

        if (lastStudyDate == yesterdayDate) {
          currentStreak++;
        } else {
          currentStreak = 1;
        }
      }

      transaction.update(userRef, {
        'xp': currentXp + earnedXp,
        'completedLessons': completedLessons + 1,
        'learningStreak': currentStreak,
        'lastStudyDate': todayDate,
      });
    });
  }

  // Memperbarui XP setelah pengguna menyelesaikan quiz
  Future<void> completeQuizSession({
    required int earnedXp,
    required String sessionId,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User belum login');
    }

    if (earnedXp < 0) {
      throw Exception('XP tidak boleh negatif');
    }

    if (sessionId.trim().isEmpty) {
      throw Exception('Session ID tidak boleh kosong');
    }

    final userRef = _firestore
        .collection('users')
        .doc(user.uid);

    final sessionRef = userRef
        .collection('completedQuizSessions')
        .doc(sessionId);

    await _firestore.runTransaction((transaction) async {
      final sessionSnapshot = await transaction.get(sessionRef);

      // Mencegah XP bertambah dua kali untuk session yang sama
      if (sessionSnapshot.exists) {
        return;
      }

      final userSnapshot = await transaction.get(userRef);

      if (!userSnapshot.exists) {
        throw Exception('Data pengguna tidak ditemukan');
      }

      final data = userSnapshot.data() ?? {};
      final currentXp = (data['xp'] as num?)?.toInt() ?? 0;

      transaction.update(userRef, {
        'xp': currentXp + earnedXp,
      });

      transaction.set(sessionRef, {
        'earnedXp': earnedXp,
        'completedAt': FieldValue.serverTimestamp(),
      });
    });
  }

  // Mengambil statistik belajar pengguna
  Future<Map<String, dynamic>> getLearningStats() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User belum login');
    }

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .get();

    if (!snapshot.exists) {
      throw Exception('Data pengguna tidak ditemukan');
    }

    final data = snapshot.data() ?? {};

    return {
      'xp': (data['xp'] as num?)?.toInt() ?? 0,
      'completedLessons':
          (data['completedLessons'] as num?)?.toInt() ?? 0,
      'learningStreak':
          (data['learningStreak'] as num?)?.toInt() ?? 0,
    };
  }
}
