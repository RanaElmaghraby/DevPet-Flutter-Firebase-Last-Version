import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../services/codeforces_service.dart';
import '../../services/database_service.dart';
import '../../widgets/user_background.dart';

class ProblemsScreen extends StatefulWidget {
  const ProblemsScreen({super.key});

  @override
  State<ProblemsScreen> createState() => _ProblemsScreenState();
}

class _ProblemsScreenState extends State<ProblemsScreen> {
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final api = CodeforcesService();
  final db = DatabaseService();

  late Stream<Map<String, dynamic>> userStream;

  bool isLoading = false;
  String message = '';

  @override
  void initState() {
    super.initState();
    userStream = db.getCodeforcesData();
  }

  Future<void> saveAccount() async {
    if (!formKey.currentState!.validate()) return;

    await runAction(() async {
      final handle = await api.getUser(
        controller.text.trim(),
      );

      await db.saveCodeforcesHandle(handle);

      return 'Account saved successfully!';
    });
  }

  Future<void> syncProblems(String handle) async {
    await runAction(() async {
      final problems = await api.getSolvedProblems(handle);

      final count = await db.syncProblems(
        handle,
        problems,
      );

      return count == 0
          ? 'No new solved problems'
          : '$count new problems! +${count * 5} XP';
    });
  }

  Future<void> runAction(
    Future<String> Function() action,
  ) async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
      message = '';
    });

    try {
      final result = await action();

      if (!mounted) return;

      setState(() => message = result);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        message = 'Unable to complete request. Try again.';
      });
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text('Problems'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          const UserBackground(),

          SafeArea(
            child: StreamBuilder<Map<String, dynamic>>(
              stream: userStream,

              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          userStream = db.getCodeforcesData();
                        });
                      },
                      child: const Text('Retry'),
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final data = snapshot.data!;
                final handle = data['codeforcesHandle'] as String?;
                final solved = data['solvedProblems'] ?? 0;

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20),

                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(
                        maxWidth: 500,
                      ),

                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,

                        children: [
                          const Icon(
                            Icons.code,
                            size: 60,
                            color: AppColors.primary,
                          ),

                          const SizedBox(height: 15),

                          const Text(
                            'Codeforces',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),

                          const SizedBox(height: 20),

                          if (handle == null)
                            Form(
                              key: formKey,

                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: controller,
                                    enabled: !isLoading,

                                    decoration: const InputDecoration(
                                      labelText: 'Codeforces Handle',
                                      border: OutlineInputBorder(),
                                    ),

                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Enter your handle';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 15),

                                  ElevatedButton(
                                    onPressed: isLoading
                                        ? null
                                        : saveAccount,

                                    child: const Text('Save Account'),
                                  ),
                                ],
                              ),
                            )
                          else ...[
                            Text(
                              '@$handle',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 20),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              'Solved Problems: $solved',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 18),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              'Earn 5 XP for each new solved problem',
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 20),

                            ElevatedButton(
                              onPressed: isLoading
                                  ? null
                                  : () => syncProblems(handle),

                              child: const Text('Sync Problems'),
                            ),
                          ],

                          const SizedBox(height: 15),

                          if (isLoading)
                            const Center(
                              child: CircularProgressIndicator(),
                            ),

                          Text(
                            message,
                            textAlign: TextAlign.center,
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
  }
}