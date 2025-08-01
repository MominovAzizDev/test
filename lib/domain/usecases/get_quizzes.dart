import '../entities/quiz.dart';
import '../repositories/quiz_repository.dart';

class GetQuizzes {
  final QuizRepository repository;

  GetQuizzes(this.repository);

  Stream<List<Quiz>> call() {
    return repository.getQuizzes();
  }
}
