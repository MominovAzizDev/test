import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/quiz_model.dart';
import '../../domain/entities/quiz_result.dart';

class FirebaseDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<QuizModel>> getQuizzes() {
    return _firestore.collection('quizzes').snapshots().map(
          (snapshot) =>
              snapshot.docs.map((doc) => QuizModel.fromFirestore(doc)).toList(),
        );
  }

  Future<QuizModel?> getQuizById(String id) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('quizzes').doc(id).get();
      if (doc.exists) {
        return QuizModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> updatePlayCount(String quizId) async {
    await _firestore.collection('quizzes').doc(quizId).update({
      'played': FieldValue.increment(1),
    });
  }

  Future<void> saveResult(QuizResult result) async {
    await _firestore.collection('results').add({
      'quizId': result.quizId,
      'correctAnswers': result.correctAnswers,
      'totalQuestions': result.totalQuestions,
      'percentage': result.percentage,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}