import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import "package:oneupiq/widgets/button.dart";
import "package:oneupiq/widgets/otp_box.dart";
import "package:oneupiq/screens/signupscreens/subscription.dart";

class SignupOtpForm extends StatefulWidget {
  final TextEditingController emailcontroller;
  const SignupOtpForm({super.key, required this.emailcontroller});

  @override
  State<SignupOtpForm> createState() => _SignupOtpFormState();
}

class _SignupOtpFormState extends State<SignupOtpForm> {
  // 6 controllers and focus nodes for OTP boxes
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  bool otpVerified = false;
  // Timer
  late Timer _timer;
  int _secondsRemaining = 54;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 54;
    _canResend = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
        setState(() => _canResend = true);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _onResend() {
    if (!_canResend) return;
    for (var c in _controllers) {
      c.clear();
    }
    _focusNodes[0].requestFocus();
    _startTimer();
  }

  String get _formattedTime {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _timer.cancel();
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF2F4F7),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Back Button ──
              Padding(
                padding: EdgeInsets.only(top: 20.h, bottom: 65.h),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, size: 18),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 36.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 24.h),

                      // ── Title ──
                      Text(
                        'Verify Email',
                        style: TextStyle(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1A1A2E),
                        ),
                      ),

                      SizedBox(height: 10.h),

                      // ── Subtitle ──
                      Text(
                        'Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF747474),
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 36.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          6,
                          (index) => OtpBox(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],

                            onChanged: (value) {
                              setState(() {
                                otpVerified =
                                    value.length == 1 &&
                                    _controllers.every(
                                      (c) => c.text.length == 1,
                                    );
                              });
                              if (value.length == 1 && index < 5) {
                                // Move to next box
                                _focusNodes[index + 1].requestFocus();
                              } else if (value.isEmpty && index > 0) {
                                // Move to previous box on delete
                                _focusNodes[index - 1].requestFocus();
                              }
                            },
                          ),
                        ),
                      ),

                      SizedBox(height: 24.h),

                      // ── Timer ──
                      Text(
                        _formattedTime,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1A1A2E),
                        ),
                      ),

                      SizedBox(height: 8.h),

                      // ── Resend ──
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Didn't receive code? ",
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xFF747474),
                            ),
                          ),
                          GestureDetector(
                            onTap: _onResend,
                            child: Text(
                              'Send Again',
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                color: _canResend
                                    ? const Color(0xFF2F6EAA)
                                    : Colors.grey.shade400,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Expanded(child: SizedBox()),

                      // ── Verify Button ──
                      PrimaryButton(
                        text: 'Verify',
                        borderColor: otpVerified
                            ? const Color(0xFF2F6EAA)
                            : Colors.grey.shade300,
                        onPressed: otpVerified
                            ? () async {
                                SharedPreferences prefs =
                                    await SharedPreferences.getInstance();

                                await prefs.setBool("isLoggedIn", true);

                                await prefs.setString(
                                  "email",
                                  widget.emailcontroller.text,
                                );

                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Subscription(),
                                  ),
                                );
                              }
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
