import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/home.dart';
import 'package:oneupiq/widgets/image_selection.dart';

class ChildCard extends StatelessWidget {
  final ChildData child;
  final VoidCallback? onTap;
  final bool showArrow; // ← add this

  const ChildCard({
    super.key,
    required this.child,
    this.onTap,
    this.showArrow = false, // ← default false
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 278.w,
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Avatar + Name + Age ──
            Row(
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundImage: AssetImage(child.imagePath),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        child.name,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        child.age,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: const Color(0xFF747474),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // ── Overall Progress Label ──
            Text(
              'Overall Progress',
              style: TextStyle(fontSize: 11.sp, color: const Color(0xFF747474)),
            ),

            SizedBox(height: 6.h),

            // ── Progress % + Circle ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${(child.progress * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF2F6EAA),
                  ),
                ),
                SizedBox(
                  width: 36.w,
                  height: 36.h,
                  child: Stack(
                    children: [
                      AppImage("assets/images/kid.png", radius: 50.r),
                      CircularProgressIndicator(
                        value: child.progress,
                        strokeWidth: 3,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF2F6EAA),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // ── Arrow (optional) ──
            if (showArrow) ...[
              SizedBox(height: 8.h),
              Center(
                child: Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.grey.shade400,
                  size: 20.sp,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
