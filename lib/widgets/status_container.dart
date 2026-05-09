import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final EdgeInsetsGeometry? padding;
  final double radius;

  const CategoryChip({
    super.key,
    required this.label,
    this.backgroundColor = const Color(0xFFDDE8F5),
    this.textColor = const Color(0xFF2F6EAA),
    this.fontSize = 13,
    this.fontWeight = FontWeight.w500,
    this.padding,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: fontSize.sp,
          color: textColor,
          fontWeight: fontWeight,
        ),
      ),
    );
  }
}
