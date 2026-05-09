enum TabStatus { todo, inProgress, completed }

class ActivityItem {
  final String title;
  final String category;
  final String difficulty;
  final String duration;
  final TabStatus status;
  final String? timer;
  const ActivityItem({
    required this.title,
    required this.category,
    required this.difficulty,
    required this.duration,
    required this.status,
    this.timer,
  });
}
