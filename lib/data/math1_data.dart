import '../models/lesson.dart';

List<Lesson> math1Lessons = [

  Lesson(

    title: 'Límites',

    explanation:
        'Los límites estudian el comportamiento de una función cuando x se acerca a un valor.',

    formula:
        'lim x→a f(x)',

    example:
        'lim x→2 (x²)',

    steps: [

      'Paso 1: Sustituimos x = 2.',

      'Paso 2: Elevamos al cuadrado.',

      'Paso 3: 2² = 4.',

      'Resultado final: 4.',
    ],

    exercise:
        'lim x→3 (x²)',

    answer:
        '9',
  ),

  Lesson(

    title: 'Derivadas',

    explanation:
        'Las derivadas representan la tasa de cambio.',

    formula:
        'd/dx (x²) = 2x',

    example:
        'd/dx (x²)',

    steps: [

      'Paso 1: Aplicar regla de potencia.',

      'Paso 2: Multiplicar por el exponente.',

      'Paso 3: Restar 1 al exponente.',

      'Resultado: 2x.',
    ],

    exercise:
        'd/dx (x³)',

    answer:
        '3x²',
  ),
];