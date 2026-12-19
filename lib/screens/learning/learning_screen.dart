import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../services/database_service.dart';
import '../../widgets/user_background.dart';

class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key});

  @override
  State<LearningScreen> createState() =>
      _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  final List<String> topics = const [
    'Arrays',
    'Linked Lists',
    'Stacks',
    'Queues',
    'Trees',
    'Graphs',
  ];

  late Stream<List<String>> completedTopicsStream;

  @override
  void initState() {
    super.initState();
    loadTopics();
  }

  void loadTopics() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    completedTopicsStream =
        DatabaseService().getCompletedTopics(uid);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text('Learning'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Stack(
        fit: StackFit.expand,

        children: [
          const UserBackground(),

          SafeArea(
            child: StreamBuilder<List<String>>(
              stream: completedTopicsStream,

              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Unable to load topics',
                        ),

                        const SizedBox(height: 10),

                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              loadTopics();
                            });
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final completedTopics = snapshot.data!;

                final completedCount = topics
                    .where(
                      (topic) =>
                          completedTopics.contains(topic),
                    )
                    .length;

                return Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: 0.7,
                          ),
                          borderRadius:
                              BorderRadius.circular(18),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [
                            const Text(
                              'Learning Progress',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              '$completedCount / ${topics.length} Topics Completed',
                              style: const TextStyle(
                                fontSize: 16,
                                color: AppColors.primary,
                              ),
                            ),

                            const SizedBox(height: 15),

                            LinearProgressIndicator(
                              value: completedCount /
                                  topics.length,

                              color: AppColors.primary,
                              backgroundColor: Colors.white,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      Expanded(
                        child: ListView.builder(
                          itemCount: topics.length,

                          itemBuilder: (context, index) {
                            final topic = topics[index];

                            final isCompleted =
                                completedTopics.contains(
                              topic,
                            );

                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: 12,
                              ),

                              child: InkWell(
                                borderRadius:
                                    BorderRadius.circular(18),

                                onTap: () {
                                  context.push(
                                    '/quiz',
                                    extra: topic,
                                  );
                                },

                                child: Container(
                                  padding:
                                      const EdgeInsets.all(15),

                                  decoration: BoxDecoration(
                                    color:
                                        Colors.white.withValues(
                                      alpha: 0.7,
                                    ),

                                    borderRadius:
                                        BorderRadius.circular(
                                      18,
                                    ),
                                  ),

                                  child: Row(
                                    children: [
                                      Icon(
                                        isCompleted
                                            ? Icons.check_circle
                                            : Icons.menu_book,

                                        color: isCompleted
                                            ? Colors.green
                                            : AppColors.primary,

                                        size: 30,
                                      ),

                                      const SizedBox(width: 15),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,

                                          children: [
                                            Text(
                                              topic,

                                              style:
                                                  const TextStyle(
                                                fontSize: 18,
                                                fontWeight:
                                                    FontWeight
                                                        .bold,
                                                color: AppColors
                                                    .primary,
                                              ),
                                            ),

                                            const SizedBox(
                                              height: 5,
                                            ),

                                            Text(
                                              isCompleted
                                                  ? 'Completed'
                                                  : '2 Questions - 10 XP',

                                              style: TextStyle(
                                                color: isCompleted
                                                    ? Colors.green
                                                    : AppColors
                                                        .primary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const Icon(
                                        Icons.arrow_forward_ios,
                                        size: 18,
                                        color: AppColors.primary,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}