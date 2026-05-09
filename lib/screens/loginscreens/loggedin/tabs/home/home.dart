import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/image_selection.dart';
import "package:oneupiq/widgets/mychild_card.dart";
import "package:oneupiq/widgets/childactivity_card.dart";
import "package:oneupiq/screens/loginscreens/loggedin/tabs/my_children/child_detail_screen.dart";
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/screens/activity_detail_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/screens/notification_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/milestone/milestone.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/profile.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/my_children/my_children_screen.dart';
import 'package:oneupiq/models/activity_model.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final File? userImage;

  const HomeScreen({super.key, this.userName = 'Jennifer', this.userImage});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(
      label: 'Home',
      imagePath: "assets/images/nav_inactivehome.png",
      activeImagePath: "assets/images/nav_home_active.png",
      iconWidth: 24,
      iconHeight: 24,
    ),
    _NavItem(
      label: 'Milestones',
      imagePath: "assets/images/nav_milestone.png",
      activeImagePath: "assets/images/nav_milestone_active.png",
      iconWidth: 24,
      iconHeight: 24,
    ),
    _NavItem(
      label: 'My Children',
      imagePath: "assets/images/nav_child.png",
      activeImagePath: "assets/images/nav_child_active.png",
      iconWidth: 24,
      iconHeight: 24,
    ),
    _NavItem(
      label: 'Profile',
      imagePath: "assets/images/nav_profile.png",
      activeImagePath: "assets/images/nav_profile_active.png",
      iconWidth: 24,
      iconHeight: 24,
    ),
  ];

  // ── Sample Children Data ──
  final List<ChildData> _children = const [
    ChildData(
      name: 'Adrian',
      age: '24 months',
      progress: 0.45,
      imagePath: 'assets/images/adrian.png',
    ),
    ChildData(
      name: 'Aaron',
      age: '24 months',
      progress: 0.20,
      imagePath: 'assets/images/aaron.png',
    ),
    ChildData(
      name: 'Colin',
      age: '18 months',
      progress: 0.60,
      imagePath: 'assets/images/colin.png',
    ),
  ];

  // ── Sample Activities Data ──
  final List<ActivityData> _activities = const [
    ActivityData(
      childName: 'Adrian',
      childImage: 'assets/images/adrian.png',
      category: 'Reasoning',
      title: 'Social & Emotional',
      difficulty: 'Medium',
      duration: '10 Minutes',
      status: ActivityStatus.todo,
    ),
    ActivityData(
      childName: 'Colin',
      childImage: 'assets/images/colin.png',
      category: 'Reasoning',
      title: 'Social & Emotional',
      difficulty: 'Medium',
      duration: '10 Minutes',
      status: ActivityStatus.inProgress,
      timer: '09:37',
    ),
    ActivityData(
      childName: 'Wesley',
      childImage: 'assets/images/wesley.png',
      category: 'Reasoning',
      title: 'Social & Emotional',
      difficulty: 'Medium',
      duration: '10 Minutes',
      status: ActivityStatus.completed,
    ),
  ];

  Widget _buildNavIcon(_NavItem item, bool isActive) {
    if (item.imagePath != null) {
      final path = isActive && item.activeImagePath != null
          ? item.activeImagePath!
          : item.imagePath!;
      return Image.asset(
        path,
        width: item.iconWidth.w,
        height: item.iconHeight.h,
      );
    }
    return Icon(
      isActive ? item.activeIcon : item.icon,
      size: item.iconWidth.sp,
      color: isActive ? const Color(0xFF2F6EAA) : const Color(0xFF9E9E9E),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Bar ──
            SizedBox(height: 8.h),

            // ── Body ──
            Expanded(
              child: _selectedIndex == 0
                  ? _HomeBody(
                      children: _children,
                      activities: _activities,
                      userName: widget.userName,
                      userImage: widget.userImage,
                    )
                  : _selectedIndex == 1
                  ? const MilestonesScreen()
                  : _selectedIndex == 2
                  ? const MyChildrenScreen() // ← add this
                  : ProfileScreen(
                      // ← add this
                      userName: widget.userName,
                      userImage: widget.userImage,
                    ),
            ),
          ],
        ),
      ),

      // ── Bottom Navigation Bar ──
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_navItems.length, (index) {
                final item = _navItems[index];
                final isActive = _selectedIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildNavIcon(item, isActive),
                      SizedBox(height: 4.h),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: isActive
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isActive
                              ? const Color(0xFF2F6EAA)
                              : const Color(0xFF9E9E9E),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  final List<ChildData> children;
  final List<ActivityData> activities;
  final String userName;
  final File? userImage;

  const _HomeBody({
    required this.children,
    required this.activities,
    required this.userName,
    this.userImage,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundColor: const Color(0xFFD9E6F5),
                      backgroundImage: userImage != null
                          ? FileImage(userImage!)
                          : null,
                      child: userImage == null
                          ? Icon(
                              Icons.person,
                              size: 20.sp,
                              color: const Color(0xFF2F6EAA),
                            )
                          : null,
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      'Hi, $userName',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NotificationsScreen(),
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.all(
                        8.w,
                      ), // ← controls image size inside container
                      child: AppImage(
                        "assets/images/notification.png",
                        fit: BoxFit.contain, // ← scales to fit padding area
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 12.h),

          // ── My Children Label ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              'My Children',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xFF747474),
              ),
            ),
          ),

          SizedBox(height: 12.h),

          // ── Children Cards ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: SizedBox(
              height: 140.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: children.length,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (context, index) => ChildCard(
                  child: children[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChildDetailScreen(
                          childName: children[index].name,
                          childImage: File(children[index].imagePath),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          SizedBox(height: 24.h),

          // ── All Activities Label ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              'All Activities',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xFF747474),
              ),
            ),
          ),

          SizedBox(height: 12.h),

          // ── Activity Cards ──
          ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            separatorBuilder: (_, __) => SizedBox(height: 25.h),
            itemBuilder: (context, index) => ActivityCard(
              childname: activities[index].childName,
              imagePath: activities[index].childImage,
              activity: activities[index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ActivityDetailScreen(activity: activities[index]),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}

class ChildData {
  final String name;
  final String age;
  final double progress; // 0.0 to 1.0
  final String imagePath;
  const ChildData({
    required this.name,
    required this.age,
    required this.progress,
    required this.imagePath,
  });
}

class _NavItem {
  final String label;
  final IconData? icon;
  final IconData? activeIcon;
  final String? imagePath;
  final String? activeImagePath;
  final double iconWidth;
  final double iconHeight;

  const _NavItem({
    required this.label,
    this.icon,
    this.activeIcon,
    this.imagePath,
    this.activeImagePath,
    this.iconWidth = 24,
    this.iconHeight = 24,
  });
}
