import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/delete_success_dialog.dart';

class EditChildScreen extends StatefulWidget {
  final String childName;
  final String childImagePath;
  final String? dateOfBirth;
  final String? gender;

  const EditChildScreen({
    super.key,
    required this.childName,
    required this.childImagePath,
    this.dateOfBirth,
    this.gender,
  });

  @override
  State<EditChildScreen> createState() => _EditChildScreenState();
}

class _EditChildScreenState extends State<EditChildScreen> {
  late TextEditingController _nameController;
  final TextEditingController _dateController = TextEditingController();
  File? _selectedImage;
  int _selectedGender = 0; // 0 = Boy, 1 = Girl

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.childName);
    _dateController.text = widget.dateOfBirth ?? '';
    _selectedGender = widget.gender == 'Girl' ? 1 : 0;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _selectedImage = File(picked.path));
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 18),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2F6EAA),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1A1A2E),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dateController.text =
            '${picked.day.toString().padLeft(2, '0')}/'
            '${picked.month.toString().padLeft(2, '0')}/'
            '${picked.year}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // final halfWidth = (MediaQuery.of(context).size.width / 2 - 34).w;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12.h),

            // ── App Bar ──
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    'Edit Details',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(width: 40.w),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // ── Scrollable Body ──
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Avatar with Camera Button ──
                    Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CircleAvatar(
                            radius: 52.r,
                            backgroundColor: const Color(0xFFD9E6F5),
                            backgroundImage: _selectedImage != null
                                ? FileImage(_selectedImage!)
                                : AssetImage(widget.childImagePath)
                                      as ImageProvider,
                          ),
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Container(
                                width: 28.w,
                                height: 28.h,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF2F6EAA),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  size: 16.sp,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 28.h),

                    // ── Full Name Field ──
                    CustomTextField(
                      label: 'Full Name',
                      hintText: 'Enter Name',
                      controller: _nameController,
                    ),

                    SizedBox(height: 16.h),

                    // ── Date of Birth Field ──
                    CustomTextField(
                      label: 'Date of Birth',
                      hintText: 'Select Date',
                      controller: _dateController,
                      readOnly: true,
                      onTap: _pickDate,
                      suffixIcon: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Icon(
                          Icons.calendar_month_outlined,
                          color: Colors.grey.shade400,
                          size: 20.sp,
                        ),
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // ── Gender Selection ──
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ── Boy ──
                        PrimaryButton(
                          width: 145.w,
                          height: 68.h,
                          text: 'Boy',
                          textSize: 20,
                          prefixIcon: Icon(
                            Icons.male,
                            size: 24.sp,
                            color: const Color(0xFF2F6EAA),
                          ),
                          alignment: MainAxisAlignment.center,
                          backgroundColor: Color(0xFFFFFFFF),
                          borderColor: Color(0xFFFFFFFF),
                          textColor: Color(0xFF2F6EAA),
                          borderRadius: 15,
                          onPressed: () => setState(() => _selectedGender = 0),
                        ),

                        SizedBox(width: 14.w),

                        // ── Girl ──
                        PrimaryButton(
                          width: 145.w,
                          height: 68.h,
                          text: 'Girl',
                          textSize: 20,
                          prefixIcon: Icon(
                            Icons.female,
                            size: 24.sp,
                            color: const Color(0xFF2F6EAA),
                          ),
                          alignment: MainAxisAlignment.center,
                          backgroundColor: Color(0xFFFFFFFF),
                          borderColor: Color(0xFFFFFFFF),
                          textColor: Color(0xFF2F6EAA),
                          borderRadius: 15,
                          onPressed: () => setState(() => _selectedGender = 1),
                        ),
                      ],
                    ),

                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ),

            // ── Save Changes Button ──
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
              child: PrimaryButton(
                text: 'Save Changes',
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) =>
                        const SuccessDialog(title: 'Changes Saved'),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    Navigator.pop(context); // close dialog
                    Navigator.pop(context); // go back to previous screen
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
