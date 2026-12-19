import 'package:material_ui/material_ui.dart';

import '../../services/database_service.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/user_background.dart';
import 'quiz_data.dart';

class QuizScreen extends StatefulWidget {
  final String topic;

  const QuizScreen({
    super.key,
    required this.topic,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int questionIndex = 0;
  int score = 0;
  int? selectedAnswer;

  bool isFinished = false;
  bool isSaving = false;
  bool saveFailed = false;

  String rewardMessage = '';

  Future<void> nextQuestion() async {
    final questions = quizData[widget.topic]!;

    if (selectedAnswer == null || isSaving || isFinished) {
      return;
    }

    setState(() {
      if (selectedAnswer ==
          questions[questionIndex].correctIndex) {
        score++;
      }

      if (questionIndex == questions.length - 1) {
        isFinished = true;
      } else {
        questionIndex++;
        selectedAnswer = null;
      }
    });

    if (isFinished && score == questions.length) {
      await saveReward();
    }
  }

  Future<void> saveReward() async {
    final questions = quizData[widget.topic];

    if (isSaving ||
        !isFinished ||
        questions == null ||
        score != questions.length) {
      return;
    }

    setState(() {
      isSaving = true;
      saveFailed = false;
      rewardMessage = '';
    });

    try {
      final rewarded = await DatabaseService()
          .completeTopic(widget.topic);

      if (!mounted) return;

      setState(() {
        rewardMessage = rewarded
            ? 'You earned 10 XP!'
            : 'Topic already completed!';
      });
    }  catch (e, stackTrace) {
  debugPrint('XP ERROR: $e');
  debugPrint('$stackTrace');

  if (!mounted) return;

  setState(() {
    saveFailed = true;
    rewardMessage = 'Error: $e';
  });
}
finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  void restartQuiz() {
    if (isSaving) return;

    setState(() {
      questionIndex = 0;
      score = 0;
      selectedAnswer = null;
      isFinished = false;
      saveFailed = false;
      rewardMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = quizData[widget.topic];

    if (questions == null || questions.isEmpty) {
      return const Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            UserBackground(),
            Center(
              child: Text('No questions found'),
            ),
          ],
        ),
      );
    }

    final question = questions[questionIndex];
    final isPassed = score == questions.length;

    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: Text(widget.topic),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          const UserBackground(),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),

              child: Center(
                child: Container(
                  constraints: const BoxConstraints(
                    maxWidth: 600,
                  ),

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: 0.7,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: isFinished
                      ? Column(
                          children: [
                            Icon(
                              isPassed
                                  ? Icons.emoji_events
                                  : Icons.refresh,
                              size: 70,
                              color: AppColors.primary,
                            ),

                            const SizedBox(height: 20),

                            Text(
                              isPassed
                                  ? 'Excellent!'
                                  : 'Try Again!',
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              'Score: $score / ${questions.length}',
                            ),

                            const SizedBox(height: 15),

                            if (isSaving)
                              const CircularProgressIndicator()
                            else
                              Text(
                                isPassed
                                    ? rewardMessage
                                    : 'Answer all questions correctly to earn XP.',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                            if (saveFailed)
                              TextButton(
                                onPressed: isSaving
                                    ? null
                                    : saveReward,
                                child: const Text(
                                  'Retry Saving',
                                ),
                              ),

                            const SizedBox(height: 20),

                            ElevatedButton(
                              onPressed: isSaving
                                  ? null
                                  : restartQuiz,
                              child: const Text('Retry Quiz'),
                            ),

                            const SizedBox(height: 10),

                            OutlinedButton(
                              onPressed: isSaving
                                  ? null
                                  : () {
                                      Navigator.of(context).pop();
                                    },
                              child: const Text('Back to Learn'),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.stretch,

                          children: [
                            Text(
                              'Question ${questionIndex + 1}'
                              ' / ${questions.length}',
                            ),

                            const SizedBox(height: 10),

                            LinearProgressIndicator(
                              value: (questionIndex + 1) /
                                  questions.length,
                              color: AppColors.primary,
                              backgroundColor: Colors.white,
                            ),

                            const SizedBox(height: 20),

                            Text(
                              question.question,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),

                            const SizedBox(height: 20),

                            ...List.generate(
                              question.options.length,
                              (index) {
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: 10,
                                  ),

                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      padding:
                                          const EdgeInsets.all(16),

                                      backgroundColor:
                                          selectedAnswer == index
                                              ? AppColors.primary
                                              : Colors.white,

                                      foregroundColor:
                                          selectedAnswer == index
                                              ? Colors.white
                                              : AppColors.primary,
                                    ),

                                    onPressed: () {
                                      setState(() {
                                        selectedAnswer = index;
                                      });
                                    },

                                    child: Text(
                                      question.options[index],
                                    ),
                                  ),
                                );
                              },
                            ),

                            const SizedBox(height: 15),

                            ElevatedButton(
                              onPressed: selectedAnswer == null
                                  ? null
                                  : nextQuestion,

                              child: Text(
                                questionIndex ==
                                        questions.length - 1
                                    ? 'Finish'
                                    : 'Next',
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}