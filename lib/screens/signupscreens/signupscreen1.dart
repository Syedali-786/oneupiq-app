import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:oneupiq/widgets/button.dart";
import "package:oneupiq/screens/signupscreens/signup_form.dart";
import "package:oneupiq/screens/signupscreens/signupscreen2.dart";

class SignupScreen1 extends StatefulWidget {
  const SignupScreen1({super.key});

  @override
  State<SignupScreen1> createState() => _SignupScreen1State();
}

class _SignupScreen1State extends State<SignupScreen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            height: 651.h,
            width: 430.w,
            child: Image.asset(
              'assets/images/signup_s1.png',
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
                  "Help Your Child Grow Better",
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Give your child the foundation they deserve with thoughtfully designed activities that nurture learning, confidence, and well-rounded development.",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF747474),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 62.h),

                PrimaryButton(
                  text: "Next",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignupScreen2(),
                      ),
                    );
                  },
                  backgroundColor: const Color(0xFF2F6EAA),
                  textColor: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
