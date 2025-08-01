import '../../domain/entities/question.dart';

class QuestionModel extends Question {
  QuestionModel({
    required String question,
    required String type,
    required String imageUrl,
    required List<String> options,
    required String correctAnswer,
  }) : super(
          question: question,
          type: type,
          imageUrl: imageUrl,
          options: options,
          correctAnswer: correctAnswer,
        );

  factory QuestionModel.fromMap(Map<String, dynamic> data) {
    return QuestionModel(
      question: data['question'] ?? '',
      type: data['type'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      options: List<String>.from(data['options'] ?? []),
      correctAnswer: data['correctAnswer'] ?? '',
    );
  }
}