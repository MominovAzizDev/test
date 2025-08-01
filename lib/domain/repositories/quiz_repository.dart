import '../entities/quiz.dart';
import '../entities/quiz_result.dart';

abstract class QuizRepository {
  Stream<List<Quiz>> getQuizzes();
  Future<Quiz?> getQuizById(String id);
  Future<void> updatePlayCount(String quizId);
  Future<void> saveResult(QuizResult result);
}
