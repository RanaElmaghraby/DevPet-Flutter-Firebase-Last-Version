class LevelHelper {
  static int calculateLevel({
    required int projects,
    required int topics,
  }) {
    if (projects >= 2 && topics >= 6) {
      return 3;
    }

    if (projects >= 1 && topics >= 3) {
      return 2;
    }

    return 1;
  }
}