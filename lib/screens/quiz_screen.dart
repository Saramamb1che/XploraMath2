import 'package:flutter/material.dart';

import '../data/quiz_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;

  int score = 0;
  int? selectedAnswer;

  bool answered = false;

  void answer(int index) async {
    if (answered) return;

    setState(() {
      selectedAnswer = index;

      answered = true;
    });

    if (index == questions[currentQuestion].answer) {
      score++;
    }

    await Future.delayed(const Duration(seconds: 1));

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;

        selectedAnswer = null;

        answered = false;
      });
    } else {
      showDialog(
        context: context,

        builder: (_) => AlertDialog(
          title: const Text('Quiz terminado 🎉'),

          content: Text('Tu puntaje fue $score/${questions.length}'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                Navigator.pop(context);
              },

              child: const Text('Finalizar'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            LinearProgressIndicator(
              value: (currentQuestion + 1) / questions.length,
            ),

            const SizedBox(height: 30),

            Text(
              question.question,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            ...List.generate(question.options.length, (index) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(20),
                    backgroundColor: answered
                        ? index == question.answer
                              ? Colors.green
                              : index == selectedAnswer
                              ? Colors.red
                              : Colors.white
                        : Colors.white,
                    side: BorderSide(
                      color: answered
                          ? index == question.answer
                                ? Colors.green
                                : index == selectedAnswer
                                ? Colors.red
                                : Colors.grey.shade300
                          : Colors.grey.shade300,
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => answer(index),
                  child: Text(
                    question.options[index],
                    style: TextStyle(
                      fontSize: 18,
                      color: answered
                          ? index == question.answer || index == selectedAnswer
                                ? Colors.white
                                : Colors.black
                          : Colors.black,
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
