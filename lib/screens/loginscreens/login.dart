import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';
import 'package:oneupiq/screens/loginscreens/forgotpassword.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/home.dart';
import 'package:oneupiq/screens/signupscreens/signup_form.dart';
import 'package:oneupiq/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF2F4F7),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 40.h),
                  // ── Logo ──
                  Image.asset(
                    'assets/images/1q.png',
                    width: 87.14.w,
                    height: 85.h,
                  ),
                  SizedBox(height: 16.h),
                  // ── Title ──
                  Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1A1A2E),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  // ── Subtitle ──
                  Text(
                    'Lorem ipsum Lorem ipsum Lorem ipsum',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF747474),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 36.h),
                  // ── Email Field ──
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
                  SizedBox(height: 10.h),
                  CustomTextField(
                    controller: _emailController,
                    hintText: 'Enter email',
                    hintTextColor: const Color(0xFF747474),
                    keyboardType: TextInputType.emailAddress,
                    fillColor: Colors.white,
                    prefixIcon: Image.asset(
                      "assets/images/Message 36.png",
                      scale: 5.h,
                      color: const Color(0xFF747474),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    // ── EMAIL VALIDATION ADDED HERE ──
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
                  SizedBox(height: 16.h),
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
                    hintText: 'Enter password',
                    hintTextColor: const Color(0xFF747474),
                    keyboardType: TextInputType.visiblePassword,
                    fillColor: Colors.white,
                    showEyeIcon: true,
                    isPassword: true,
                    prefixIcon: Image.asset(
                      "assets/images/Lock 2.png",
                      scale: 5.h,
                      color: const Color(0xFF747474),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }
                      if (value.length < 8) {
                        return 'Must be at least 8 characters';
                      }
                      if (!RegExp(r'[A-Z]').hasMatch(value)) {
                        return 'Must contain at least one uppercase letter';
                      }
                      if (!RegExp(r'[0-9]').hasMatch(value)) {
                        return 'Must contain at least one number';
                      }
                      if (!RegExp(r'[!@#\$&*~.,?":{}|<>]').hasMatch(value)) {
                        return 'Must contain at least one special character';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  // ── Forgot Password ──
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const forgotPassword(),
                          ),
                        );
                      },
                      child: Text(
                        'Forgot Password?',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF2F6EAA),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 28.h),
                  // ── Login Button ──
                  PrimaryButton(
                    text: "Login",
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();

                        // Save login state
                        await prefs.setBool("isLoggedIn", true);

                        // (Optional) save email
                        await prefs.setString("email", _emailController.text);

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 24.h),
                  // ── Or Continue With Divider ──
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
                  SizedBox(height: 20.h),
                  // ── Social Login Buttons ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialButton(
                        icon: Icons.apple,
                        isIcon: true,
                        onTap: () {},
                      ),
                      SizedBox(width: 16.w),
                      _socialButton(
                        imagePath: 'assets/images/google.png',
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
                              builder: (context) => const SignupForm(),
                            ),
                          );
                        },
                        child: Text(
                          'Sign Up',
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

  Widget _socialButton({
    String? imagePath,
    IconData? icon,
    bool isIcon = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56.w,
        height: 56.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Center(
          child: isIcon
              ? Icon(icon, size: 28.sp)
              : Image.asset(imagePath!, scale: 5.5.h),
        ),
      ),
    );
  }
}
