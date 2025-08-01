import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/quiz.dart';
import 'question_model.dart';

class QuizModel extends Quiz {
  QuizModel({
    required String id,
    required String title,
    required String description,
    required String imageUrl,
    required int coin,
    required int totalQuestions,
    required int played,
    required int favorited,
    required int shared,
    required List<QuestionModel> questions,
  }) : super(
          id: id,
          title: title,
          description: description,
          imageUrl: imageUrl,
          coin: coin,
          totalQuestions: totalQuestions,
          played: played,
          favorited: favorited,
          shared: shared,
          questions: questions,
        );

  factory QuizModel.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return QuizModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      coin: data['coin'] ?? 0,
      totalQuestions: data['totalQuestions'] ?? 0,
      played: data['played'] ?? 0,
      favorited: data['favorited'] ?? 0,
      shared: data['shared'] ?? 0,
      questions: (data['questions'] as List? ?? [])
          .map((q) => QuestionModel.fromMap(q))
          .toList(),
    );
  }
}