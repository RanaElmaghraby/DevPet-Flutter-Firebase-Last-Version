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


  factory DashboardData.fromJson(Map<String, dynamic> json) {
  return DashboardData(
    username: json['username'] ?? 'Developer',
    level: json['level'] ?? 1,
    xp: json['xp'] ?? 0,
    projectsCount: json['projects'] ?? 0,
    solvedProblems: json['solvedProblems'] ?? 0,
    completedTopics: json['topicsLearned'] ?? 0,
  );
}
}
