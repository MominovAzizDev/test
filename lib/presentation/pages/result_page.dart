import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final bool isCorrect;
  final VoidCallback onNext;

  ResultPage({required this.isCorrect, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isCorrect ? Colors.green : Colors.red,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCorrect ? Icons.check_circle : Icons.cancel,
              color: Colors.white,
              size: 100,
            ),
            SizedBox(height: 20),
            Text(
              isCorrect ? 'Correct!' : 'Incorrect!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            if (isCorrect)
              Text(
                '+5XP',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              )
            else
              Text(
                'Pyshhrr- That was close',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: onNext,
              child: Text('Next'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: isCorrect ? Colors.green : Colors.red,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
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
}