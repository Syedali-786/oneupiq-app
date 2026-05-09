import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/my_children/child_detail_screen.dart';
import 'package:oneupiq/widgets/image_selection.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/home.dart';
import "package:oneupiq/screens/signupscreens/babypage_view/babyscreen.dart";

// ── Sample Data ──
const List<ChildData> _myChildren = [
  ChildData(
    name: 'Adrian',
    age: '24 months',
    progress: 0.50,
    imagePath: 'assets/images/adrian.png',
  ),
  ChildData(
    name: 'Colin',
    age: '20 months',
    progress: 0.90,
    imagePath: 'assets/images/colin.png',
  ),
  ChildData(
    name: 'Wesley',
    age: '24 months',
    progress: 0.45,
    imagePath: 'assets/images/wesley.png',
  ),
  ChildData(
    name: 'Aaron',
    age: '24 months',
    progress: 0.20,
    imagePath: 'assets/images/aaron.png',
  ),
];

class MyChildrenScreen extends StatelessWidget {
  const MyChildrenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 8.h),

        // ── Title + Add Button ──
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              const Spacer(),
              Text(
                'My Children',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => BabyScreen()),
                      );
                    },

                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 30.sp,
                        color: const Color(0xFF2F6EAA),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 16.h),

        // ── My Children Label ──
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'My Children',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF747474),
              ),
            ),
          ),
        ),

        SizedBox(height: 10.h),

        // ── Children List ──
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: _myChildren.length,
            separatorBuilder: (_, __) => SizedBox(height: 14.h),
            itemBuilder: (context, index) {
              return _ExpandableChildCard(
                child: _myChildren[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChildDetailScreen(
                        childName: _myChildren[index].name,
                        childImagePath: _myChildren[index].imagePath,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),

        SizedBox(height: 16.h),
      ],
    );
  }
}

class _ExpandableChildCard extends StatefulWidget {
  final ChildData child;
  final VoidCallback onTap;

  const _ExpandableChildCard({required this.child, required this.onTap});

  @override
  State<_ExpandableChildCard> createState() => _ExpandableChildCardState();
}

class _ExpandableChildCardState extends State<_ExpandableChildCard> {
  bool _isExpanded = false;

  late final List<_CategoryItem> _categories = [
    _CategoryItem(
      label: 'Language',
      progress: 0.20,
      color: Color(0xFF5994F4),
      iconPath: 'assets/images/language.png',
      backgroundcolor: Color(0xFF5994F4).withValues(alpha: 0.15),
    ),
    _CategoryItem(
      label: 'Reasoning',
      progress: 0.20,
      color: Color(0xFFF459B3),
      iconPath: 'assets/images/reasoning.png',
      backgroundcolor: const Color(0xFFF459B3).withValues(alpha: 0.15),
    ),
    _CategoryItem(
      label: 'Memory',
      progress: 0.20,
      color: Color(0xFF4CD964),
      iconPath: 'assets/images/memory.png',
      backgroundcolor: const Color(0xFF4CD964).withValues(alpha: 0.15),
    ),
    _CategoryItem(
      label: 'Movement',
      progress: 0.20,
      color: Color(0xFF9747FF),
      iconPath: 'assets/images/movement.png',
      backgroundcolor: const Color(0xFF9747FF).withValues(alpha: 0.15),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Avatar + Name + Progress Ring ──
            Row(
              children: [
                CircleAvatar(
                  radius: 22.r,
                  backgroundImage: AssetImage(widget.child.imagePath),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.child.name,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        widget.child.age,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF747474),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 48.w,
                  height: 48.h,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: widget.child.progress,
                        strokeWidth: 3,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF2F6EAA),
                        ),
                      ),
                      AppImage(
                        'assets/images/kid.png',
                        width: 49.w,
                        height: 49.h,
                        radius: 46.r,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            Text(
              'Overall Progress',
              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF747474)),
            ),
            Text(
              '${(widget.child.progress * 100).toInt()}%',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF2F6EAA),
              ),
            ),
            if (_isExpanded) ...[
              SizedBox(height: 16.h),
              ..._categories.map(
                (cat) => Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: Row(
                    children: [
                      Image.asset(cat.iconPath, width: 34.w, height: 34.h),
                      SizedBox(width: 8.w),
                      SizedBox(
                        width: 80.w,
                        child: Text(
                          cat.label,
                          style: TextStyle(fontSize: 14.sp),
                        ),
                      ),
                      Expanded(child: SizedBox()),
                      Expanded(
                        child: Stack(
                          children: [
                            // ── Background ──
                            Container(
                              height: 5.h,
                              width: 75.w,
                              decoration: BoxDecoration(
                                color: cat.backgroundcolor,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            // ── Progress ──
                            FractionallySizedBox(
                              widthFactor: cat.progress,
                              child: Container(
                                height: 5.h,
                                decoration: BoxDecoration(
                                  color: cat.color,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        '${(cat.progress * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF747474),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            SizedBox(height: 8.h),
            Center(
              child: SizedBox(
                width: double.infinity,
                child: GestureDetector(
                  onTap: () => setState(() => _isExpanded = !_isExpanded),
                  child: Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.grey.shade400,
                    size: 30.sp,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryItem {
  final String label;
  final double progress;
  final Color color;
  final Color backgroundcolor;
  final String iconPath;

  const _CategoryItem({
    required this.label,
    required this.progress,
    required this.color,
    required this.backgroundcolor,
    required this.iconPath,
  });
}
