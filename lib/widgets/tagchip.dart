import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TagChip extends StatelessWidget {
  final IconData? icon;
  final String label;
  final String? imagePath; // for asset image
  final double imageWidth;
  final double imageHeight;

  const TagChip({
    Key? key,
    this.icon,
    required this.label,
    this.imagePath,
    this.imageWidth = 20,
    this.imageHeight = 20,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Show image if provided, otherwise icon
          if (imagePath != null)
            Image.asset(
              imagePath!,
              width: imageWidth.w,
              height: imageHeight.h,
              fit: BoxFit.contain,
            )
          else if (icon != null)
            Icon(icon, size: 14.sp, color: const Color(0xFF747474)),

          SizedBox(width: 4.w),

          Text(
            label,
            style: TextStyle(fontSize: 12.sp, color: const Color(0xFF747474)),
          ),
        ],
      ),
    );
  }
}
