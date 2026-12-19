import '../../models/question_model.dart';

const Map<String, List<QuestionModel>> quizData = {
  'Arrays': [
    QuestionModel(
      question: 'What is the first index of an array?',
      options: ['0', '1', '2', '-1'],
      correctIndex: 0,
    ),
    QuestionModel(
      question: 'What is the time complexity of accessing an array by index?',
      options: ['O(n)', 'O(1)', 'O(log n)', 'O(n²)'],
      correctIndex: 1,
    ),
  ],

  'Linked Lists': [
    QuestionModel(
      question: 'What does a linked list node contain?',
      options: [
        'Only data',
        'Only an index',
        'Data and a reference',
        'Only a size',
      ],
      correctIndex: 2,
    ),
    QuestionModel(
      question: 'Can linked lists grow dynamically?',
      options: ['Yes', 'No', 'Only once', 'Never'],
      correctIndex: 0,
    ),
  ],

  'Stacks': [
    QuestionModel(
      question: 'Which principle does a stack follow?',
      options: ['FIFO', 'LIFO', 'Random', 'Sorted'],
      correctIndex: 1,
    ),
    QuestionModel(
      question: 'Which operation removes the top element?',
      options: ['Push', 'Peek', 'Pop', 'Insert'],
      correctIndex: 2,
    ),
  ],

  'Queues': [
    QuestionModel(
      question: 'Which principle does a queue follow?',
      options: ['LIFO', 'Random', 'FIFO', 'Sorted'],
      correctIndex: 2,
    ),
    QuestionModel(
      question: 'Which operation adds an element to a queue?',
      options: ['Pop', 'Enqueue', 'Dequeue', 'Peek'],
      correctIndex: 1,
    ),
  ],

  'Trees': [
    QuestionModel(
      question: 'What is the top node of a tree called?',
      options: ['Leaf', 'Edge', 'Child', 'Root'],
      correctIndex: 3,
    ),
    QuestionModel(
      question: 'How many children can a binary tree node have at most?',
      options: ['1', '2', '3', '4'],
      correctIndex: 1,
    ),
  ],

  'Graphs': [
    QuestionModel(
      question: 'What does a graph consist of?',
      options: [
        'Vertices and edges',
        'Arrays only',
        'Stacks only',
        'Roots only',
      ],
      correctIndex: 0,
    ),
    QuestionModel(
      question: 'Which data structure is used in BFS?',
      options: ['Stack', 'Tree', 'Queue', 'Array'],
      correctIndex: 2,
    ),
  ],
};