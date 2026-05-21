import '../models/question.dart';

List<Question> questions = [
  // =========================
  // TEORÍA
  // =========================
  Question(
    question: '¿Qué estudian los límites?',

    options: ['Matrices', 'Funciones', 'Vectores', 'Ángulos'],

    answer: 1,
  ),

  Question(
    question: '¿Qué representa una derivada?',

    options: ['Área', 'Tasa de cambio', 'Matriz', 'Vector'],

    answer: 1,
  ),

  Question(
    question: '¿Qué calcula una integral definida?',

    options: ['Pendiente', 'Área bajo la curva', 'Raíz', 'Límite'],

    answer: 1,
  ),

  Question(
    question: '¿Qué incluye una integral indefinida?',

    options: ['Una constante C', 'Un límite', 'Un vector', 'Una matriz'],

    answer: 0,
  ),

  Question(
    question: '¿Qué símbolo representa una derivada?',

    options: ['∫', 'Δ', 'd/dx', 'Σ'],

    answer: 2,
  ),

  // =========================
  // EJERCICIOS
  // =========================
  Question(
    question: '¿Cuál es la derivada de x²?',

    options: ['2x', 'x²', 'x', '4x'],

    answer: 0,
  ),

  Question(
    question: 'Resolver: lim x→2 (x²)',

    options: ['2', '4', '8', '1'],

    answer: 1,
  ),

  Question(
    question: '∫ 2x dx = ?',

    options: ['x² + C', '2 + C', 'x³', '2x²'],

    answer: 0,
  ),

  Question(
    question: '¿Cuál es la derivada de x³?',

    options: ['3x²', 'x²', '3x', 'x³'],

    answer: 0,
  ),

  Question(
    question: '∫ x² dx = ?',

    options: ['x³/3 + C', 'x²', '2x', 'x³'],

    answer: 0,
  ),
];
