import 'package:flutter/material.dart';
import '../../data/datasources/firebase_datasource.dart';
import '../../data/repositories/quiz_repository_impl.dart';
import '../../domain/usecases/get_quizzes.dart';
import '../../domain/entities/quiz.dart';
import '../widgets/quiz_card.dart';

class QuizHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final datasource = FirebaseDatasource();
    final repository = QuizRepositoryImpl(datasource);
    final getQuizzes = GetQuizzes(repository);

    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      body: StreamBuilder<List<Quiz>>(
        stream: getQuizzes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'No quizzes available',
                style: TextStyle(color: Colors.white),
              ),
            );
          }
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              Quiz quiz = snapshot.data![index];
              return QuizCard(quiz: quiz);
            },
          );
        },
      ),
    );
  }
}