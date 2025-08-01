import 'package:figmaquiz/domain/entities/question.dart';

class Quiz {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final int coin;
  final int totalQuestions;
  final int played;
  final int favorited;
  final int shared;
  final List<Question> questions;

  Quiz({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.coin,
    required this.totalQuestions,
    required this.played,
    required this.favorited,
    required this.shared,
    required this.questions,
  });
}