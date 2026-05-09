class MilestoneData {
  final String category;
  final int completed;
  final int total;
  final String badgeTitle;

  double get progress => completed / total;

  const MilestoneData({
    required this.category,
    required this.completed,
    required this.total,
    required this.badgeTitle,
  });
}
