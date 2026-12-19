import 'package:material_ui/material_ui.dart';
import 'dashboard_data.dart';
import 'dashboard_card.dart';
import 'dashboard_sidebar.dart';
import '../../widgets/fish_animation.dart';
import '../../widgets/background_widget.dart';
import '../../core/theme/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  final DashboardData data;

  const DashboardScreen({
    super.key,
    this.data = const DashboardData(),
  });

  @override
  Widget build(BuildContext context) {

    String fishName = 'Baby Fish';
    String userTitle = 'Ocean Beginner';

    if (data.level == 2) {
      fishName = 'Cool Fish';
      userTitle = 'Silver Explorer';
    } else if (data.level >= 3) {
      fishName = 'Golden Shark';
      userTitle = 'Ocean Legend';
    }

    // Calculate XP progress
    final xpProgress = (data.xp % 30) / 30;

    // Calculate Codeforces progress
    final problemProgress = data.solvedProblems % 10;

    return Scaffold(
      body: Stack(
        children: [

          // Background
          BackgroundWidget(level: data.level),

          SafeArea(
            child: Row(
              children: [

                // Sidebar
                const DashboardSidebar(),

                // Dashboard content
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {

                      return SingleChildScrollView(
                        child: Center(
                          child: Container(
                            width: double.infinity,

                            constraints: const BoxConstraints(
                              maxWidth: 1000,
                            ),

                            padding: const EdgeInsets.all(20),

                            child: Column(
                              children: [

                                // App title
                                const Text(
                                  'DevPet',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),

                                const SizedBox(height: 15),

                                // Fish profile card
                                Container(
                                  width: double.infinity,

                                  padding: const EdgeInsets.all(15),

                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.55),
                                    borderRadius: BorderRadius.circular(25),
                                  ),

                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      FishAnimation(
                                        level: data.level,
                                      ),

                                      const SizedBox(height: 4),

                                      Text(
                                        data.username,
                                        style: const TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primary,
                                        ),
                                      ),

                                      Text(
                                        '$fishName - Level ${data.level}',
                                        style: const TextStyle(
                                          color: AppColors.primary,
                                          fontSize: 16,
                                        ),
                                      ),

                                      Text(
                                        userTitle,
                                        style: const TextStyle(
                                          color: AppColors.primary,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const SizedBox(height: 8),

                                      Text(
                                        '${data.xp} Total XP',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primary,
                                        ),
                                      ),

                                      const SizedBox(height: 8),

                                      // XP progress
                                      SizedBox(
                                        width: 250,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(20),

                                          child: LinearProgressIndicator(
                                            value: xpProgress,
                                            minHeight: 10,
                                            backgroundColor: Colors.white,
                                            valueColor:
                                                const AlwaysStoppedAnimation(
                                              AppColors.achievement,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 15),

                                // Statistics cards
                                GridView.count(
                                  crossAxisCount:
                                      constraints.maxWidth > 650 ? 3 : 1,

                                  shrinkWrap: true,

                                  physics:
                                      const NeverScrollableScrollPhysics(),

                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,

                                  childAspectRatio: 2.5,

                                  children: [

                                    DashboardCard(
                                      title: 'Projects',
                                      value: '${data.projectsCount}',
                                    ),

                                    DashboardCard(
                                      title: 'Solved Problems',
                                      value: '${data.solvedProblems}',
                                    ),

                                    DashboardCard(
                                      title: 'Topics Learned',
                                      value: '${data.completedTopics}',
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 15),

                                // Codeforces progress
                                Container(
                                  width: double.infinity,

                                  padding: const EdgeInsets.all(18),

                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.65),
                                    borderRadius: BorderRadius.circular(20),
                                  ),

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,

                                        children: [

                                          const Flexible(
                                            child: Text(
                                              'Codeforces Progress',
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.primary,
                                              ),
                                            ),
                                          ),

                                          Text(
                                            '$problemProgress / 10',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 12),

                                      LinearProgressIndicator(
                                        value: problemProgress / 10,
                                        minHeight: 12,
                                        backgroundColor: Colors.white,
                                        valueColor:
                                            const AlwaysStoppedAnimation(
                                          AppColors.primary,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),

                                      const SizedBox(height: 8),

                                      const Text(
                                        'Keep solving problems to complete your progress',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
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
          ),
        ],
      ),
    );
  }
}
