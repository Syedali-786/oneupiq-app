import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/widgets/textfield_widget.dart";
import "package:oneupiq/widgets/button.dart";
import "package:oneupiq/screens/loginscreens/otp_form.dart";

class forgotPassword extends StatefulWidget {
  const forgotPassword({super.key});

  @override
  State<forgotPassword> createState() => _forgotPasswordState();
}

class _forgotPasswordState extends State<forgotPassword> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        backgroundColor: const Color(0xFFF2F4F7),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 40.h),

                // ── Logo ──
                //Image.asset('assets/images/1q.png', width: 87.14.w, height: 85.h),
                SizedBox(height: 16.h),

                // ── Title ──
                Padding(
                  padding: EdgeInsets.only(top: 61.h),
                  child: Column(
                    children: [
                      Align(
                        alignment: AlignmentGeometry.center,
                        child: Text(
                          'Reset Password',
                          style: TextStyle(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1A1A2E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10.h),

                // ── Subtitle ──
                Text(
                  'Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum ',
                  style: TextStyle(fontSize: 14.sp, color: Color(0xFF747474)),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: CustomTextField(
                    label: 'Email',
                    hintText: 'Enter Email',
                    controller: _emailController,
                    isPassword:
                        false, // handles obscureText + visibility toggle automatically
                    prefixIcon: Image.asset(
                      'assets/images/Message 36.png',
                      scale: 3.5.h,
                      color: const Color(0xFF747474),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      }
                      final emailRegex = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      );
                      if (!emailRegex.hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                ),
                const Expanded(child: SizedBox()),
                //const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
                  child: PrimaryButton(
                    text: "Next",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const OtpForm(),
                          ),
                        );
                      }
                      // Handle send reset link action
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
