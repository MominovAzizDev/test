import '../repositories/quiz_repository.dart';

class UpdatePlayCount {
  final QuizRepository repository;

  UpdatePlayCount(this.repository);

  Future<void> call(String quizId) {
    return repository.updatePlayCount(quizId);
  }
}
