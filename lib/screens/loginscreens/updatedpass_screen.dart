import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/screens/loginscreens/login.dart';

class UpdatedPassScreen extends StatefulWidget {
  const UpdatedPassScreen({super.key});

  @override
  State<UpdatedPassScreen> createState() => _UpdatedPassScreenState();
}

class _UpdatedPassScreenState extends State<UpdatedPassScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(top: 305.h),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/pass_tick.png',
                  width: 160.w,
                  height: 160.h,
                ),
                SizedBox(height: 20.h),
                Text(
                  "Password Updated",
                  style: TextStyle(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF747474),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
