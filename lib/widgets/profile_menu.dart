import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData? icon; // ← made optional
  final String? imagePath; // ← add this
  final double? imageSize; // ← add this
  final String label;
  final bool showArrow;
  final VoidCallback onTap;

  const ProfileMenuItem({
    required this.label,
    required this.onTap,
    this.icon,
    this.imagePath,
    this.imageSize,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          children: [
            // ── Icon Box ──
            Container(
              width: 36.w,
              height: 36.h,
              decoration: BoxDecoration(
                // color: const Color(0xFFEEF3FF),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: imagePath != null
                    ? Image.asset(
                        imagePath!,
                        width: (imageSize ?? 20).w,
                        height: (imageSize ?? 20).h,
                        //color: const Color(0xFF2F6EAA),
                      )
                    : Icon(icon, size: 20.sp, color: const Color(0xFF2F6EAA)),
              ),
            ),

            SizedBox(width: 14.w),

            // ── Label ──
            Expanded(
              child: Text(
                label,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500),
              ),
            ),

            // ── Arrow (optional) ──
            if (showArrow)
              Icon(
                Icons.chevron_right,
                size: 20.sp,
                color: Colors.grey.shade400,
              ),
          ],
        ),
      ),
    );
  }
}
