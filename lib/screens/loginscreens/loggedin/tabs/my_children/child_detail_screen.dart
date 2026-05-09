import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/childactivity_card.dart';
import 'package:oneupiq/widgets/categoryring.dart';
import 'package:oneupiq/models/activity_model.dart';
import 'package:oneupiq/models/categorydata.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/screens/activity_detail_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/screens/progress_screen.dart';

class ChildDetailScreen extends StatefulWidget {
  final String childName;
  final File? childImage;
  final String? childImagePath;

  const ChildDetailScreen({
    super.key,
    required this.childName,
    this.childImage,
    this.childImagePath,
  });

  @override
  State<ChildDetailScreen> createState() => _ChildDetailScreenState();
}

class _ChildDetailScreenState extends State<ChildDetailScreen> {
  int _selectedTab = 0; // 0 = To Do, 1 = In Progress, 2 = Completed

  // ── Category Progress Data ──
  final List<CategoryData> _categories = const [
    CategoryData(label: 'Language', progress: 0.13, color: Color(0xFF5994F4)),
    CategoryData(label: 'Reasoning', progress: 0.13, color: Color(0xFFF459B3)),
    CategoryData(label: 'Memory', progress: 0.13, color: Color(0xFF4CD964)),
    CategoryData(label: 'Movement', progress: 0.13, color: Color(0xFF9747FF)),
  ];

  // ── Activities Data ──
  final List<ActivityData> _activities = const [
    ActivityData(
      childName: 'Adrian', // ← add
      childImage: 'assets/images/adrian.png', // ← add
      title: 'Social & Emotional',
      category: 'Reasoning',
      difficulty: 'Medium',
      duration: '10 Minutes',
      status: ActivityStatus.todo,
    ),
    ActivityData(
      childName: 'Adrian',
      childImage: 'assets/images/adrian.png',
      title: 'Social & Emotional',
      category: 'Reasoning',
      difficulty: 'Medium',
      duration: '10 Minutes',
      status: ActivityStatus.inProgress,
      timer: '09:47',
    ),
    ActivityData(
      childName: 'Adrian',
      childImage: 'assets/images/adrian.png',
      title: 'Social & Emotional',
      category: 'Reasoning',
      difficulty: 'Medium',
      duration: '10 Minutes',
      status: ActivityStatus.completed,
      timer: '10:00',
    ),
  ];

  List<ActivityData> get _filteredActivities {
    switch (_selectedTab) {
      case 0:
        return _activities
            .where((a) => a.status == ActivityStatus.todo)
            .toList();
      case 1:
        return _activities
            .where((a) => a.status == ActivityStatus.inProgress)
            .toList();
      case 2:
        return _activities
            .where((a) => a.status == ActivityStatus.completed)
            .toList();
      default:
        return _activities;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12.h),

            // ── App Bar ──
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    widget.childName,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  CircleAvatar(
                    radius: 18.r,
                    backgroundColor: const Color(0xFFD9E6F5),
                    backgroundImage: widget.childImage != null
                        ? FileImage(widget.childImage!)
                        : widget.childImagePath != null
                        ? AssetImage(widget.childImagePath!) as ImageProvider
                        : null,
                    child:
                        widget.childImage == null &&
                            widget.childImagePath == null
                        ? Icon(
                            Icons.person,
                            size: 18.sp,
                            color: const Color(0xFF2F6EAA),
                          )
                        : null,
                  ),
                ],
              ),
            ),

            SizedBox(height: 8.h),

            // ── Scrollable Body ──
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Progress Card ──
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          // ── Header ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Progress',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF747474),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ProgressScreen(),
                                    ),
                                  );
                                },
                                child: Row(
                                  children: [
                                    Text(
                                      'More Stats',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xFF2F6EAA),
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      size: 16.sp,
                                      color: const Color(0xFF2F6EAA),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 14.h),

                          // ── Milestones + Activities ──
                          Row(
                            children: [
                              // Milestones
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(12.w),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3F3F3),
                                    borderRadius: BorderRadius.circular(15.r),
                                  ),
                                  child: Column(
                                    // crossAxisAlignment:
                                    //     CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,

                                        children: [
                                          Image.asset(
                                            "assets/images/milestone_child_detail.png",
                                            width: 28.w,
                                            height: 28.h,
                                          ),
                                          SizedBox(width: 6.w),
                                          Text(
                                            'Milestones',
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              color: const Color(0xFFFF8A14),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 6.h),
                                      Text(
                                        textAlign: TextAlign.center,
                                        '110/120',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF747474),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(width: 12.w),

                              // Activities
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(12.w),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3F3F3),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/activities.png",
                                            width: 28.w,
                                            height: 28.h,
                                          ),
                                          SizedBox(width: 6.w),
                                          Text(
                                            'Activities',

                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              color: const Color(0xFF05B917),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 6.h),
                                      Text(
                                        '23',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF747474),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 16.h),

                          // ── Category Rings ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: _categories
                                .map((cat) => CategoryRing(data: cat))
                                .toList(),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // ── Activities Label ──
                    Text(
                      'All Activities',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: const Color(0xFF747474),
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // ── Tab Bar ──
                    Row(
                      children: [
                        Container(
                          height: 42.h,
                          width: 120.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: _TabButton(
                            label: 'To Do',
                            index: 0,
                            selectedIndex: _selectedTab,
                            onTap: (i) => setState(() => _selectedTab = i),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Container(
                          height: 42.h,
                          width: 120.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: _TabButton(
                            label: 'In Progress',
                            index: 1,
                            selectedIndex: _selectedTab,
                            onTap: (i) => setState(() => _selectedTab = i),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Container(
                          height: 42.h,
                          width: 120.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: _TabButton(
                            label: 'Completed',
                            index: 2,
                            selectedIndex: _selectedTab,
                            onTap: (i) => setState(() => _selectedTab = i),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 12.h),

                    // ── Filtered Activity Cards ──
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _filteredActivities.length,
                      separatorBuilder: (_, __) => SizedBox(height: 12.h),
                      itemBuilder: (context, index) {
                        return ActivityCard(
                          childname: _filteredActivities[index].childName,
                          imagePath: _filteredActivities[index].childImage,
                          activity: _filteredActivities[index],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ActivityDetailScreen(
                                  activity: _filteredActivities[index],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────
// ── Tab Button ──
// ────────────────────────────────────────────────
class _TabButton extends StatelessWidget {
  final String label;
  final int index;
  final int selectedIndex;
  final Function(int) onTap;

  const _TabButton({
    required this.label,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == selectedIndex;
    return GestureDetector(
      // ← remove Expanded wrapper
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2F6EAA) : Colors.transparent,
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            color: isActive ? Colors.white : const Color(0xFF747474),
          ),
        ),
      ),
    );
  }
}
