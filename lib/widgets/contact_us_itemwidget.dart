import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ────────────────────────────────────────────────
// ── Contact Item ──
// ────────────────────────────────────────────────
class ContactItem extends StatelessWidget {
  final IconData? icon;
  final String? imagePath;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ContactItem({
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.icon,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          // ── Icon Box ──
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              color: const Color(0xFFDDE8F5),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Center(
              child: imagePath != null
                  ? Image.asset(
                      imagePath!,
                      width: 24.w,
                      height: 24.h,
                      color: const Color(0xFF2F6EAA),
                    )
                  : Icon(icon, size: 22.sp, color: const Color(0xFF2F6EAA)),
            ),
          ),

          SizedBox(width: 14.w),

          // ── Title + Subtitle ──
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A2E),
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: const Color(0xFF747474),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
