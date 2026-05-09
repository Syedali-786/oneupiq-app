import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';

class PolicySection extends StatelessWidget {
  final String index;
  final String title;

  const PolicySection({super.key, required this.index, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Title ──
          Text(
            "$index $title",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1F2937),
            ),
          ),

          SizedBox(height: 8.h),

          // ── Paragraph ──
          Text(
            "OneUpIQ helps parents nurture their child’s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.\n\n"
            "OneUpIQ helps parents nurture their child’s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas.",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xFF8E8E93),
            ),
          ),
        ],
      ),
    );
  }
}
