import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/babyinfocard.dart';
import "dart:io";
import "package:oneupiq/screens/signupscreens/babypage_view/babyscreen.dart";
import "package:oneupiq/screens/loginscreens/loggedin/tabs/home/home.dart";

class PageFourth extends StatelessWidget {
  final PageController controller;
  final TextEditingController nameController;
  final TextEditingController dateController;
  final File? imagefile;
  String gender = '';
  PageFourth({
    required this.controller,
    required this.nameController,
    required this.dateController,
    required this.gender,
    this.imagefile,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25.h),
          RichText(
            text: TextSpan(
              text: 'Personalized plan for your baby’s ',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              children: const <TextSpan>[
                TextSpan(
                  text: 'development',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFF8A14),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 40.h),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/celebration_1.png",
                  height: 150.h,
                  width: 150.w,
                ),
                SizedBox(height: 30.h),
                Text(
                  "Profile Created",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "You have created an account successfully. Track your baby's progress hassle-free",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Color.fromRGBO(116, 116, 116, 1),
                  ),
                ),
                SizedBox(height: 40.h),
                BabyInfoCard(
                  image: imagefile,
                  nameController: nameController,
                  dateController: dateController,
                  gender: gender,
                ),
              ],
            ),
          ),

          Spacer(),
          PrimaryButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false,
              );
            },
            text: "Done",
            width: double.infinity,
            height: 48.h,
            textSize: 16.sp,
            borderRadius: 50.r,
          ),
          SizedBox(height: 20.h),
          PrimaryButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BabyScreen()),
              );
            },
            backgroundColor: Color(0xFFFFFFFF),
            textColor: Color(0xFF2F6EAA),
            text: "+ Add More",
          ),
        ],
      ),
    );
  }
}
