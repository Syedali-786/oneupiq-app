import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/progressbar_widget.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/progressbar_pages/preferences_screen_one.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/progressbar_pages/preferences_screen_two.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/progressbar_pages/preferences_screen_three.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  int _selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),

            Row(
              children: [
                Expanded(
                  child: StepAppBar(
                    totalSteps: 5,
                    currentStep: 5,
                    subSteps: 4,

                    currentSubStep: _currentPage,
                    onBack: () {
                      if (_currentPage > 0) {
                        _controller.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.ease,
                        );
                      } else {
                        Navigator.pop(context);
                      }
                    },
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                children: [
                  PreferencesScreenOne(
                    controller: _controller,
                    selectedIndex: _selectedIndex,
                    onSelect: (index) {
                      setState(() => _selectedIndex = index);
                    },
                  ),
                  PreferencesScreenTwo(controller: _controller),
                  PreferencesScreenThree(controller: _controller),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
