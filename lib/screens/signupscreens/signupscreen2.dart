import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:oneupiq/widgets/button.dart";
import "package:oneupiq/screens/signupscreens/signup_form.dart";
import "package:oneupiq/screens/signupscreens/signupscreen3.dart";

class SignupScreen2 extends StatefulWidget {
  const SignupScreen2({super.key});

  @override
  State<SignupScreen2> createState() => _SignupScreen2State();
}

class _SignupScreen2State extends State<SignupScreen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            height: 651.h,
            width: 430.w,
            child: Image.asset(
              'assets/images/signup_s2.png',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(0.0.w, 66.0.h, 20.0.w, 0.0.h),
            child: Align(
              alignment: Alignment.topRight,
              child: PrimaryButton(
                height: 40,
                width: 55,
                text: "Skip",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupForm()),
                  );
                },
                backgroundColor: Color(0xFF121212).withOpacity(0.2),
                textColor: Color(0xFFFFFFFF),
                borderColor: Colors.transparent,
                textSize: 16.sp,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 642.h, left: 20.w, right: 20.w),
            child: Column(
              children: [
                Text(
                  "Track Every Child, Perfectly",
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Create personalized profiles for each child and unlock age-specific activities, progress insights, and milestone tracking—tailored uniquely to their growth journey.",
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
                      text: "Next",
                      height: 48.h,
                      width: 311.w,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen3(),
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
