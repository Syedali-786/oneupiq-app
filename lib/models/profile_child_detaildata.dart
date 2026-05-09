class ProfileChildData {
  final String name;
  final String imagePath;
  final String age; // ← add

  const ProfileChildData({
    required this.name,
    required this.imagePath,
    required this.age, // ← add
  });
}

const List<ProfileChildData> profileChildren = [
  ProfileChildData(
    name: 'Adrian',
    imagePath: 'assets/images/adrian.png',
    age: '24 Months',
  ),
  ProfileChildData(
    name: 'Ema',
    imagePath: 'assets/images/aaron.png',
    age: '20 Months',
  ),
  ProfileChildData(
    name: 'Brian',
    imagePath: 'assets/images/colin.png',
    age: '18 Months',
  ),
];
