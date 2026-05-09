import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/plain_container_card.dart';

class PreferencesScreenTwo extends StatelessWidget {
  final PageController controller;

  const PreferencesScreenTwo({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25.h),
          Text(
            "How active is your child physically?",
            style: TextStyle(fontSize: 23.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 25.h),
          SelectableOptionCard(
            text: "Prefers calm play (puzzles, drawing)",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Somewhat active (short play sessions)",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Moderately active (enjoys running, outdoor games)",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Very active (can’t stay still, loves sports)",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
        ],
      ),
    );
  }
}
