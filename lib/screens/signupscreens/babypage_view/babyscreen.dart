import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/progressbar_widget.dart';
import "package:oneupiq/screens/signupscreens/babypage_view/babygender_screen.dart";
import "package:oneupiq/screens/signupscreens/babypage_view/babyname_screen.dart";
import "package:oneupiq/screens/signupscreens/babypage_view/photo_page.dart";
import "package:oneupiq/screens/signupscreens/babypage_view/agepage.dart";
import "package:oneupiq/screens/signupscreens/babypage_view/fifth_bar/firstpage.dart";
import 'dart:io';

class BabyScreen extends StatefulWidget {
  const BabyScreen({super.key});
  @override
  State<BabyScreen> createState() => _BabyScreenState();
}

class _BabyScreenState extends State<BabyScreen> {
  final PageController _controller = PageController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  int _currentPage = 0;
  String _gender = "";
  int _subPage = 0;
  File? _imagefile;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 10.h),

            // Step App Bar (DYNAMIC NOW)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: StepAppBar(
                totalSteps: 5,
                currentStep: _currentPage + 1,
                subSteps: _currentPage == 4 ? 4 : 1,
                currentSubStep: _currentPage == 4 ? _subPage : 0,
                onBack: () {
                  if (_currentPage > 0) {
                    // ← go to previous page in PageView
                    _controller.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.ease,
                    );
                  } else {
                    // ← only exit PageView on first page
                    Navigator.pop(context);
                  }
                },
                // showSkip: true,
              ),
            ),
            // Pages
            Expanded(
              child: PageView(
                controller: _controller,
                physics: NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  GenderPage(
                    controller: _controller,
                    onGenderSelected: (gender) {
                      // ← add
                      setState(() => _gender = gender);
                    },
                  ),
                  NamePage(
                    controller: _controller,
                    nameController: _nameController,
                  ), // ← pass it
                  PhotoPage(
                    controller: _controller,
                    nameController: _nameController,
                    onImageSelected: (file) {
                      // ← add this
                      setState(() => _imagefile = file);
                    },
                  ),
                  AgePage(
                    controller: _controller,
                    nameController: _nameController,
                    dateController: _dateController,
                  ),
                  // In BabyScreen
                  LastGroupPage(
                    controller: _controller,
                    nameController: _nameController, // ← add this
                    imagefile: _imagefile,
                    dateController: _dateController, // ← add this
                    gender: _gender, // ← add this
                    onSubPageChanged: (index) {
                      setState(() => _subPage = index);
                    },
                    // ← add this
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
