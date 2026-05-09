import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppProgressBar extends StatelessWidget {
  final double value; // 0.0 to 1.0
  final double? width;
  final double height;
  final Color color;
  final Color backgroundColor;
  final double borderRadius;

  const AppProgressBar({
    super.key,
    required this.value,
    this.width,
    this.height = 6,
    this.color = const Color(0xFF2F6EAA),
    this.backgroundColor = const Color(0xFFE0E0E0),
    this.borderRadius = 10,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width != null ? width!.w : double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius.r),
        child: LinearProgressIndicator(
          value: value,
          minHeight: height.h,
          backgroundColor: backgroundColor,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    );
  }
}
