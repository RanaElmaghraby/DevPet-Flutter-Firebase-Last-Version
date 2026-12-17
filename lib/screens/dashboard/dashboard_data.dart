
class DashboardData {
  final String username;
  final int level;
  final int xp;
  final int projectsCount;
  final int solvedProblems;
  final int completedTopics;

  const DashboardData({
    this.username = 'Developer',
    this.level = 1,
    this.xp = 0,
    this.projectsCount = 0,
    this.solvedProblems = 0,
    this.completedTopics = 0,
  });
}
