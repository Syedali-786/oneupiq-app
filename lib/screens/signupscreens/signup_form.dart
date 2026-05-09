import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';
import 'package:oneupiq/screens/signupscreens/signup_otpform.dart';
import 'package:oneupiq/screens/loginscreens/login.dart';
import 'package:oneupiq/auth_service.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/home.dart';

bool isChecked = false;

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});
  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  // bool _obscurePassword = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // void createAccount() async {
  //   if (_formKey.currentState!.validate() && isChecked) {
  //     setState(() => _isLoading = true);

  //     String email = _emailController.text.trim();
  //     String password = _passwordController.text.trim();
  //     String confirmPassword = _confirmPasswordController.text.trim();
  //     if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text('Please fill in all fields.')),
  //       );
  //       setState(() => _isLoading = false);
  //       return;
  //     }
  //     if (password != confirmPassword) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text('Passwords do not match.')),
  //       );
  //       setState(() => _isLoading = false);
  //       return;
  //     } else {
  //       ScaffoldMessenger.of(
  //         context,
  //       ).showSnackBar(const SnackBar(content: Text('Verify using OTP!')));
  //     }

  //     setState(() => _isLoading = false);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF2F4F7),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 10.h),

                  // ── Logo ──
                  Image.asset(
                    'assets/images/1q.png',
                    width: 87.14.w,
                    height: 85.h,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1A1A2E),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Lorem ipsum Lorem ipsum Lorem ipsum',
                    style: TextStyle(fontSize: 14.sp, color: Color(0xFF747474)),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 35.h),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Email',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF1A1A2E),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Enter email',
                    prefixIcon: Image.asset(
                      "assets/images/Message 36.png",
                      scale: 5.h,
                    ),
                    showEyeIcon: false,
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

                  SizedBox(height: 25.h),

                  // ── Password Field ──
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF1A1A2E),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CustomTextField(
                    controller: _passwordController,
                    isPassword: true,
                    keyboardType: TextInputType.visiblePassword,
                    hintText: 'Enter Password',
                    prefixIcon: Image.asset(
                      "assets/images/Lock 2.png",
                      scale: 5.h,
                    ),
                    showEyeIcon: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }

                      // Check length
                      if (value.length < 8) {
                        return 'Must be at least 8 characters';
                      }

                      // Check for at least one uppercase letter
                      if (!RegExp(r'[A-Z]').hasMatch(value)) {
                        return 'Must contain at least one uppercase letter';
                      }

                      // Check for at least one number
                      if (!RegExp(r'[0-9]').hasMatch(value)) {
                        return 'Must contain at least one number';
                      }

                      // Check for special characters (e.g., ! @ # $ & * ~ . ,)
                      if (!RegExp(r'[!@#\$&*~.,?":{}|<>]').hasMatch(value)) {
                        return 'Must contain at least one special character';
                      }

                      return null; // Password is valid
                    },
                  ),
                  SizedBox(height: 25.h),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Confirm Password',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF1A1A2E),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CustomTextField(
                    controller: _confirmPasswordController,

                    keyboardType: TextInputType.visiblePassword,
                    hintText: 'Confirm Password',
                    prefixIcon: Image.asset(
                      "assets/images/Lock 2.png",
                      scale: 5.h,
                    ),
                    showEyeIcon: true,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      CheckboxWidget(),
                      Text(
                        'Agree to ',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF747474),
                        ),
                      ),
                      Text(
                        'Terms and Conditions',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF2F6EAA),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  PrimaryButton(
                    text: "Continue",
                    onPressed: () {
                      if (_formKey.currentState!.validate() && isChecked) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupOtpForm(
                              emailcontroller: _emailController,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 25.h),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: Colors.grey.shade400,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Text(
                          'Or Continue with',
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: Colors.grey.shade400,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 16.h),

                  // ── Social Login Buttons ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Apple
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 56.w,
                          height: 56.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Icon(Icons.apple, size: 28.sp),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      // Google
                      GestureDetector(
                        onTap: () async {
                          setState(() => _isLoading = true);

                          final result = await _authService.signInWithGoogle();

                          setState(() => _isLoading = false);

                          if (result != null) {
                            // ← success, navigate to home
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen(
                                  userName: result.user?.displayName ?? 'User',
                                ),
                              ),
                              (route) => false,
                            );
                          } else {
                            // ← failed, show error
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Google Sign In failed. Try again.',
                                ),
                              ),
                            );
                          }
                        },
                        child: _isLoading
                            ? const CircularProgressIndicator() // ← show loader
                            : Container(
                                width: 56.w,
                                height: 56.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/google.png',
                                  scale: 5.5.sp,
                                ),
                              ),
                      ),
                    ],
                  ),

                  SizedBox(height: 28.h),

                  // ── Sign Up Link ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: const Color(0xFF2F6EAA),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CheckboxWidget extends StatefulWidget {
  const CheckboxWidget({super.key});

  @override
  State<CheckboxWidget> createState() => _CheckboxState();
}

class _CheckboxState extends State<CheckboxWidget> {
  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: isChecked,
      checkColor: Color(0xFFFFFFFF),
      activeColor: Color(0xFF2F6EAA),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
      onChanged: (bool? value) {
        setState(() {
          isChecked = value!;
        });
      },
    );
  }
}
