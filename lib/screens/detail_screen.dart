import 'package:flutter/material.dart';

import '../models/lesson.dart';

class DetailScreen extends StatefulWidget {

  final Lesson lesson;

  const DetailScreen({
    super.key,
    required this.lesson,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {

  bool showAnswer = false;

  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {

    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    animation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    );

    controller.forward();
  }

  @override
  Widget build(BuildContext context) {

    final lesson = widget.lesson;

    return Scaffold(

      appBar: AppBar(
        title: Text(lesson.title),
      ),

      body: FadeTransition(

        opacity: animation,

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const Text(
                '📘 Concepto',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Container(

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  lesson.explanation,
                  style: const TextStyle(fontSize: 18),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                '✍️ Ejemplo',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Container(

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  lesson.example,
                  style: const TextStyle(fontSize: 28),
                ),
              ),

              const SizedBox(height: 20),

              ...List.generate(

                lesson.steps.length,

                (index) {

                  return AnimatedContainer(

                    duration: Duration(
                      milliseconds: 400 + (index * 200),
                    ),

                    margin: const EdgeInsets.only(bottom: 15),

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Text(
                      lesson.steps[index],
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              const Text(
                '🧠 Ejercicio',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Container(

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  lesson.exercise,
                  style: const TextStyle(fontSize: 28),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () {

                    setState(() {
                      showAnswer = !showAnswer;
                    });
                  },

                  child: Text(
                    showAnswer
                        ? 'Ocultar respuesta'
                        : 'Mostrar respuesta',
                  ),
                ),
              ),

              const SizedBox(height: 20),

              AnimatedContainer(

                duration: const Duration(milliseconds: 500),

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: showAnswer

                    ? Text(
                        lesson.answer,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      )

                    : const SizedBox(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}