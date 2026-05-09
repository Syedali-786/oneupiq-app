import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:oneupiq/widgets/button.dart";
import "package:oneupiq/screens/signupscreens/signup_form.dart";

class SignupScreen3 extends StatefulWidget {
  const SignupScreen3({super.key});

  @override
  State<SignupScreen3> createState() => _SignupScreen3State();
}

class _SignupScreen3State extends State<SignupScreen3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            height: 651.h,
            width: 430.w,
            child: Image.asset(
              'assets/images/signup_s3.png',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 642.h, left: 20.w, right: 20.w),
            child: Column(
              children: [
                Text(
                  "See Real Progress, Every Day",
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Complete guided activities, achieve milestones, and watch your child’s abilities improve through clear progress charts and meaningful achievements.",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF747474),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 62.h),
                Row(
                  children: [
                    PrimaryButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      height: 48.h,
                      width: 64.w,
                      borderColor: Color(0xFF2F6EAA),
                      backgroundColor: Colors.white,
                      textColor: Color(0xFF2F6EAA),
                      child: Image.asset(
                        'assets/images/icon-park_down.png',
                        width: 24.w,
                        height: 24.h,
                      ),
                    ),
                    SizedBox(width: 15.w),
                    PrimaryButton(
                      text: "Finish",
                      height: 48.h,
                      width: 311.w,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupForm(),
                          ),
                        );
                      },
                      backgroundColor: const Color(0xFF2F6EAA),
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
