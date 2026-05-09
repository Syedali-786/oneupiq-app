import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/home.dart';
import 'package:oneupiq/screens/loginscreens/login.dart';
import 'package:oneupiq/screens/signupscreens/signupscreen1.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Generated file
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Get the login status before the app starts
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932), // Figma design size (IMPORTANT)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: '1Q App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            fontFamily: 'Poppins',
            focusColor: const Color(0xFF2F6EAA),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF2F6EAA),
            ),
          ),
          home: isLoggedIn ? const HomeScreen() : const OnboardingScreen(),
        );
      },
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/oneup_splash.png',
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.fromLTRB(30.w, 8.h, 30.w, 30.h),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(30.r)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/1q.png',
                      width: 87.w,
                      height: 85.h,
                    ),

                    SizedBox(height: 20.h),

                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Keep track of your\n',
                            style: TextStyle(
                              color: const Color(0xFF1A1A2E),
                              fontSize: 33.sp,
                              fontWeight: FontWeight.w700,
                              height: 1.4,
                            ),
                          ),
                          TextSpan(
                            text: 'child progress',
                            style: TextStyle(
                              color: const Color(0xFF5994F4),
                              fontSize: 33.sp,
                              fontWeight: FontWeight.w700,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 32.h),
                    PrimaryButton(
                      text: "Login",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      backgroundColor: const Color(0xFF2F6EAA),
                      textColor: Colors.white,
                    ),
                    SizedBox(height: 10.h),
                    PrimaryButton(
                      text: "Sign Up",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupScreen1(),
                          ),
                        );
                      },
                      backgroundColor: Colors.white,
                      textColor: const Color(0xFF2F6EAA),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
