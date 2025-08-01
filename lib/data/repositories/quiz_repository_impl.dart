import '../../domain/entities/quiz.dart';
import '../../domain/entities/quiz_result.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../datasources/firebase_datasource.dart';

class QuizRepositoryImpl implements QuizRepository {
  final FirebaseDatasource datasource;

  QuizRepositoryImpl(this.datasource);

  @override
  Stream<List<Quiz>> getQuizzes() {
    return datasource.getQuizzes();
  }

  @override
  Future<Quiz?> getQuizById(String id) {
    return datasource.getQuizById(id);
  }

  @override
  Future<void> updatePlayCount(String quizId) {
    return datasource.updatePlayCount(quizId);
  }

  @override
  Future<void> saveResult(QuizResult result) {
    return datasource.saveResult(result);
  }
}
