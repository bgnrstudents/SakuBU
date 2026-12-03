class GamificationStats {
  const GamificationStats({
    required this.currentStreak,
    required this.longestStreak,
    required this.lastEvaluatedDate,
  });

  final int currentStreak;
  final int longestStreak;
  final DateTime lastEvaluatedDate;
}
