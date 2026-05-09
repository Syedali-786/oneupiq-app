import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/plain_container_card.dart';

class PageOne extends StatelessWidget {
  final PageController controller;

  const PageOne({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25.h),
          Text(
            "Which age group best describes your child’s developmental stage?",
            style: TextStyle(fontSize: 23.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 25.h),
          SelectableOptionCard(
            text:
                "Still learning basic movements \n(crawling, standing, walking)",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text:
                "Becoming independent (running, climbing, speaking short sentences)",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "School-ready (reading simple words, socializing)",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text:
                "Confident learner (good coordination, reading, and self-care)",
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
