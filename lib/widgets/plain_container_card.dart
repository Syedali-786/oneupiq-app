import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectableOptionCard extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? selectedColor;
  final Color? unselectedColor;
  final Color? selectedBorderColor;
  final Color? selectedTextColor;
  final Color? unselectedTextColor;

  const SelectableOptionCard({
    super.key,
    required this.text,
    required this.onTap,
    this.isSelected = false,
    this.selectedColor,
    this.unselectedColor,
    this.selectedBorderColor,
    this.selectedTextColor,
    this.unselectedTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: isSelected
              ? (selectedColor ?? const Color(0xFFEAF1FB))
              : (unselectedColor ?? Colors.white),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? (selectedBorderColor ?? const Color(0xFF2F6EAA))
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 21.h),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: isSelected
                ? (selectedTextColor ?? const Color(0xFF2F6EAA))
                : (unselectedTextColor ?? const Color(0xFF1C1F1E)),
          ),
        ),
      ),
    );
  }
}
