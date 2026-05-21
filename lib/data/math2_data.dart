import '../models/lesson.dart';

List<Lesson> math2Lessons = [
  Lesson(
    title: 'Integrales Indefinidas',

    explanation: 'Una integral indefinida representa una familia de funciones.',

    formula: '∫ x² dx = x³/3 + C',

    example: '∫ 2x dx',

    steps: [
      'Paso 1: Aplicar regla de integración.',

      'Paso 2: Sumar 1 al exponente.',

      'Paso 3: Dividir por el nuevo exponente.',

      'Paso 4: Agregar constante C.',

      'Resultado: x² + C.',
    ],

    exercise: '∫ x³ dx',

    answer: 'x⁴/4 + C',
  ),

  Lesson(
    title: 'Integrales Definidas',

    explanation: 'Las integrales definidas calculan el área bajo la curva.',

    formula: '∫[a,b] f(x) dx',

    example: '∫[0,2] x² dx',

    steps: [
      'Paso 1: Integrar la función.',

      'Paso 2: Evaluar en el límite superior.',

      'Paso 3: Evaluar en el límite inferior.',

      'Paso 4: Restar ambos resultados.',

      'Resultado: 8/3.',
    ],

    exercise: '∫[0,1] x² dx',

    answer: '1/3',
  ),
];
