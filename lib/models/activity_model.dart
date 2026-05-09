enum ActivityStatus { todo, inProgress, completed }

class ActivityData {
  final String childName;
  final String childImage;
  final String category;
  final String title;
  final String difficulty;
  final String duration;
  final ActivityStatus status;
  final String? timer;

  const ActivityData({
    required this.childName,
    required this.childImage,
    required this.category,
    required this.title,
    required this.difficulty,
    required this.duration,
    required this.status,
    this.timer,
  });
}
