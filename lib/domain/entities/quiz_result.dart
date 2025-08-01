class QuizResult {
  final String quizId;
  final int correctAnswers;
  final int totalQuestions;
  final int percentage;

  QuizResult({
    required this.quizId,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.percentage,
  });
}