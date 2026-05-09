import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/progressbar_widget.dart';
import 'package:oneupiq/widgets/image_avatar.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';
import "package:oneupiq/screens/signupscreens/babypage_view/babyscreen.dart";

class BabysParents extends StatefulWidget {
  const BabysParents({super.key});

  @override
  State<BabysParents> createState() => _BabysParentsState();
}

class _BabysParentsState extends State<BabysParents> {
  final TextEditingController _nameController = TextEditingController();
  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _selectedImage = File(picked.path));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF3F3F3),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),

              // ── Top Bar ──
              Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: Row(
                  children: [
                    Expanded(
                      child: StepAppBar(
                        totalSteps: 2,
                        currentStep: 2,
                        showSkip: true,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    // Text(
                    //   "Skip",
                    //   style: TextStyle(
                    //     fontSize: 14.sp,
                    //     color: const Color(0xFF747474),
                    //   ),
                    // ),
                  ],
                ),
              ),

              SizedBox(height: 25.h),

              // ── Title ──
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Tell us about baby's parents",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A2E),
                  ),
                ),
              ),

              // ── Scrollable Content ──
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      SizedBox(height: 40.h),

                      // ── Image Picker Circle ──
                      ImagePickerAvatar(
                        image: _selectedImage,
                        onTap: _pickImage,
                      ),

                      SizedBox(height: 12.h),

                      // ── Click to add a picture ──
                      Text(
                        'Click to add a picture',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF747474),
                        ),
                      ),

                      SizedBox(height: 40.h),

                      // ── Name TextField (underline style) ──
                      CustomTextField(
                        controller: _nameController,
                        hintText: 'Enter Name',
                        hintTextSize: 24.sp,
                        hintTextWeight: FontWeight.w600,
                        contentPadding: EdgeInsets.only(bottom: 8.h),
                        fillColor: Colors.transparent,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Name is required';
                          }
                          return null;
                        }, // remove background
                      ),

                      const Expanded(child: SizedBox()),

                      // ── Next Button ──
                      PrimaryButton(
                        text: 'Next',
                        onPressed: () {
                          if (_nameController.text.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const BabyScreen(),
                              ),
                            );
                          }
                        },
                      ),
                      SizedBox(height: 36.h),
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
