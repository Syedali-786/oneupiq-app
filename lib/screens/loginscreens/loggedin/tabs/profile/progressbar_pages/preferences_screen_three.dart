import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/plain_container_card.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/progressbar_pages/preferences_screen_four.dart';

class PreferencesScreenThree extends StatelessWidget {
  final PageController controller;

  const PreferencesScreenThree({required this.controller, super.key});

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
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileUpdatedScreen()),
              );
              Future.delayed(const Duration(seconds: 2), () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // go back to previous screen
              });
            },
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Speaks in short phrases",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileUpdatedScreen()),
              );
              Future.delayed(const Duration(seconds: 2), () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // go back to previous screen
              });
            },
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Can hold simple conversations",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileUpdatedScreen()),
              );
              Future.delayed(const Duration(seconds: 2), () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // go back to previous screen
              });
            },
          ),
          SizedBox(height: 12.h),
          SelectableOptionCard(
            text: "Communicates clearly and confidently",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileUpdatedScreen()),
              );
              Future.delayed(const Duration(seconds: 2), () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // go back to previous screen
              });
            },
          ),
          Spacer(),
          PrimaryButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileUpdatedScreen()),
              );
              Future.delayed(const Duration(seconds: 2), () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // go back to previous screen
              });
            },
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
