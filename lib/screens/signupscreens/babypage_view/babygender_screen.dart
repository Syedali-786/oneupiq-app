import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';

class GenderPage extends StatelessWidget {
  final PageController controller;
  final Function(String) onGenderSelected;
  const GenderPage({
    super.key,
    required this.controller,
    required this.onGenderSelected, // ← add
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25.h),
          Text(
            "Let's start with your baby's gender",
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8.h),
          Text(
            "To help us make better recommendations and have a better experience in future, please tell us a little about your baby and activities you would want to track.",
            style: TextStyle(fontSize: 14.sp, color: Color(0xFF747474)),
          ),
          SizedBox(height: 129.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PrimaryButton(
                height: 68.h,
                width: 145.w,
                textSize: 20,
                prefixIcon: Image.asset(
                  "assets/images/ion_male-outline.png",
                  height: 24.h,
                  width: 24.w,
                ),
                borderRadius: 15,
                borderColor: Color(0xFF5994F4),
                backgroundColor: Color(0xFF5994F4),
                text: 'Boy',
                onPressed: () {
                  onGenderSelected('Boy');
                  controller.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                },
              ),
              SizedBox(width: 20.w),
              PrimaryButton(
                height: 68.h,
                width: 145.w,
                textSize: 20,
                borderRadius: 15,
                prefixIcon: Image.asset(
                  "assets/images/iconoir_female.png",
                  height: 24.h,
                  width: 24.w,
                ),
                borderColor: Color(0xFFE84393),
                backgroundColor: Color(0xFFF459B3),
                text: 'Girl',
                onPressed: () => {
                  onGenderSelected('Girl'),
                  controller.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.ease,
                  ),
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
