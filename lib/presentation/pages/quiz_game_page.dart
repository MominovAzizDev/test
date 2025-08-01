import 'package:flutter/material.dart';
import '../../domain/entities/quiz.dart';
import '../../domain/entities/quiz_result.dart';
import '../../data/datasources/firebase_datasource.dart';
import '../../data/repositories/quiz_repository_impl.dart';
import '../../domain/usecases/update_play_count.dart';
import '../../domain/usecases/save_quiz_result.dart';
import 'result_page.dart';
import 'profile_page.dart';

class QuizGamePage extends StatefulWidget {
  final Quiz quiz;

  QuizGamePage({required this.quiz});

  @override
  _QuizGamePageState createState() => _QuizGamePageState();
}

class _QuizGamePageState extends State<QuizGamePage> {
  int currentQuestionIndex = 0;
  String selectedAnswer = '';
  bool showResult = false;
  bool isCorrect = false;
  int correctAnswers = 0;

  List<Color> optionColors = [
    Colors.blue,
    Colors.green,
    Colors.red,
    Colors.orange,
  ];

  @override
  void initState() {
    super.initState();
    final datasource = FirebaseDatasource();
    final repository = QuizRepositoryImpl(datasource);
    final updatePlayCount = UpdatePlayCount(repository);
    updatePlayCount(widget.quiz.id);
  }

  @override
  Widget build(BuildContext context) {
    if (showResult) {
      return ResultPage(
        isCorrect: isCorrect,
        onNext: _nextQuestion,
      );
    }

    final currentQuestion = widget.quiz.questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(),
        title: Text(
          '${currentQuestionIndex + 1}/${widget.quiz.questions.length}',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              currentQuestion.type,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: currentQuestion.imageUrl.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        currentQuestion.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(child: Text('📅', style: TextStyle(fontSize: 60)));
                        },
                      ),
                    )
                  : Center(child: Text('📅', style: TextStyle(fontSize: 60))),
            ),
            SizedBox(height: 30),
            Text(
              currentQuestion.question,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                
              ),
            ),
            SizedBox(height: 40),
            ...List.generate(currentQuestion.options.length, (index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedAnswer = currentQuestion.options[index];
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: selectedAnswer == currentQuestion.options[index]
                          ? optionColors[index % optionColors.length]
                          : optionColors[index % optionColors.length].withOpacity(0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        currentQuestion.options[index],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
            Spacer(),
            ElevatedButton(
              onPressed: selectedAnswer.isNotEmpty ? _submitAnswer : null,
              child: Text('Submit Answer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submitAnswer() {
    final currentQuestion = widget.quiz.questions[currentQuestionIndex];
    setState(() {
      isCorrect = selectedAnswer == currentQuestion.correctAnswer;
      if (isCorrect) correctAnswers++;
      showResult = true;
    });
  }

  void _nextQuestion() {
    if (currentQuestionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = '';
        showResult = false;
      });
    } else {
      final datasource = FirebaseDatasource();
      final repository = QuizRepositoryImpl(datasource);
      final saveQuizResult = SaveQuizResult(repository);
      
      final result = QuizResult(
        quizId: widget.quiz.id,
        correctAnswers: correctAnswers,
        totalQuestions: widget.quiz.questions.length,
        percentage: (correctAnswers / widget.quiz.questions.length * 100).round(),
      );
      
      saveQuizResult(result);
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ProfilePage(
            correctAnswers: correctAnswers,
            totalQuestions: widget.quiz.questions.length,
          ),
        ),
      );
    }
  }
}