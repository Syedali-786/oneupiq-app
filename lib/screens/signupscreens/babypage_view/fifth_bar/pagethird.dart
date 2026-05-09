import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/plain_container_card.dart';
import 'package:oneupiq/widgets/button.dart';

class PageThird extends StatelessWidget {
  final PageController controller;

  const PageThird({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25.h),
          Text(
            "How well does your child communicate?",
            style: TextStyle(fontSize: 23.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 25.h),
          SelectableOptionCard(
            text: "Uses gestures or single words",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Speaks in short phrases",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Can hold simple conversations",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Communicates clearly and confidently",
            onTap: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),
          Spacer(),
          PrimaryButton(
            onPressed: () => controller.nextPage(
              duration: Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
            text: "Finish",
            width: double.infinity,
            height: 48.h,
            textSize: 16.sp,
            borderRadius: 50.r,
          ),
        ],
      ),
    );
  }
}
